#!/usr/bin/env bash
# Exercise the actual entrypoint with fixture data and mock AWS/MATLAB commands.
# All writes are restricted to a temporary directory; no cloud calls are made.
set -euo pipefail
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
entrypoint="$script_dir/download_and_run.sh"
for cmd in bash jq zip unzip python3 sed mktemp; do
    command -v "$cmd" >/dev/null || { echo "Missing dependency: $cmd" >&2; exit 1; }
done
bash -n "$entrypoint"
tmp=$(mktemp -d /tmp/t1-parallel-test.XXXXXXXX)
trap 'rm -rf -- "$tmp"' EXIT
mkdir -p "$tmp/bin" "$tmp/fixture"
cat > "$tmp/fixture/metadata.json" <<'JSON'
{"EEGChannels":8,"Frequency":125,"PARALLEL_ENABLED":1,"PARALLEL_WORKERS":99,"BENCHMARK_MODE":1,"USER_ID":"wrong-user","SESSION_ID":"wrong-session"}
JSON
(cd "$tmp/fixture" && zip -q "$tmp/input.zip" metadata.json)
cat > "$tmp/bin/aws" <<'MOCK'
#!/usr/bin/env bash
set -euo pipefail
[[ "$1" == s3 && "$2" == cp ]]
printf '%s\n' "$*" >> "$TEST_ROOT/aws.log"
case "$3" in
    s3://test-upload/session.zip)
        cp "$TEST_ROOT/input.zip" "$4"
        ;;
    *)
        [[ "$4" == s3://test-results/test-user/test-session/* || "$4" == s3://test-results/benchmarks/test/config/run-1* ]]
        ;;
esac
MOCK
chmod +x "$tmp/bin/aws"

run_case() {
    local label="$1" enabled="$2" workers="$3" expected="$4" matlab_exit="$5"
    local app="$tmp/$label" status
    : > "$tmp/aws.log"
    mkdir -p "$app/output"
    touch "$app/Standard-10-20-Cap81.locs"
    # Relocate the entrypoint's fixed /app paths for isolation.
    sed "s|/app/|$app/|g" "$entrypoint" > "$app/entrypoint.sh"
    cat > "$app/run_FBCSP_Training.sh" <<'MOCK'
#!/usr/bin/env bash
set -euo pipefail
[[ "$EEGChannels" == 8 && "$sampleRate" == 125 ]]
[[ "$USER_ID" == test-user && "$SESSION_ID" == 123 ]]
[[ "${BENCHMARK_MODE:-0}" == "$EXPECTED_MODE" ]]
printf '%s/%s\n' "$PARALLEL_ENABLED" "$PARALLEL_WORKERS" > "$TEST_APP/seen"
if [[ "$TEST_MATLAB_EXIT" != 0 ]]; then
    echo "simulated MATLAB failure"
    exit "$TEST_MATLAB_EXIT"
fi
mkdir -p "$OUTPUT_DIR/sub"
echo "mock classifier" > "$OUTPUT_DIR/sub/PM.csv"
# A stale manifest should never include itself in the outputFiles list.
touch "$TEST_APP/output/manifest.json"
echo "simulated MATLAB success"
MOCK
    chmod +x "$app/run_FBCSP_Training.sh"
    local -a extra_env=(EXPECTED_MODE=0)
    if [[ "$label" == benchmark-* ]]; then
        extra_env=(EXPECTED_MODE=1 BENCHMARK_MODE=1 BENCHMARK_ID=test BENCHMARK_LABEL=config BENCHMARK_RUN_NUMBER=1 BENCHMARK_OUTPUT_KEY=benchmarks/test/config/run-1.json)
    fi
    [[ "$enabled" == unset ]] || extra_env+=("PARALLEL_ENABLED=$enabled")
    [[ "$workers" == unset ]] || extra_env+=("PARALLEL_WORKERS=$workers")
    (
        cd "$app"
        env -i PATH="$tmp/bin:$PATH" HOME="$tmp" \
            TEST_ROOT="$tmp" TEST_APP="$app" TEST_MATLAB_EXIT="$matlab_exit" \
            USER_ID=test-user SESSION_NAME=test-session SESSION_ID=123 \
            INPUT_FILE=session.zip UPLOAD_BUCKET=test-upload RESULTS_BUCKET=test-results \
            "${extra_env[@]}" bash "$app/entrypoint.sh"
    ) > "$app/log" 2>&1 && status=0 || status=$?
    if [[ "$status" != "$expected" ]]; then
        cat "$app/log" >&2
        echo "$label: expected status $expected, got $status" >&2
        return 1
    fi
    if [[ "$expected" == 2 ]]; then
        grep -q 'invalid PARALLEL_ENABLED or PARALLEL_WORKERS' "$app/log"
        [[ ! -f "$app/seen" ]]
    else
        [[ "$(cat "$app/seen")" == "${enabled/unset/0}/${workers/unset/1}" ]]
        grep -q "Parallel diag: enabled=${enabled/unset/0}, requestedWorkers=${workers/unset/1}" "$app/log"
        if [[ "$expected" == 0 ]]; then
            jq -e '.outputFiles == ["sub/PM.csv"] and .exitCode == 0 and .sessionId == "123"' "$app/output/manifest.json" >/dev/null
        else
            grep -q "MATLAB execution failed with exit code $expected" "$app/log"
            [[ ! -f "$app/output/manifest.json" ]]
        fi
    fi
    if [[ "$label" == benchmark-* ]]; then
        jq -e --argjson code "$expected" '.execution.exitCode == $code and .session.resultsPath == "benchmarks/test/config/run-1/results" and .status == (if $code == 0 then "SUCCESS" else "FAILED" end)' "$app/output/benchmark.json" >/dev/null
        grep -q 's3://test-results/benchmarks/test/config/run-1.json' "$tmp/aws.log"
    fi
    echo "PASS $label"
}

run_case serial-default unset unset 0 0
run_case parallel-2 1 2 0 0
run_case parallel-8 1 8 0 0
run_case invalid-enabled 2 1 2 0
run_case invalid-workers 1 0 2 0
run_case matlab-failure 1 2 23 23
run_case benchmark-success 1 2 0 0
run_case benchmark-failure 1 2 23 23
echo "All parallel entrypoint tests passed."
