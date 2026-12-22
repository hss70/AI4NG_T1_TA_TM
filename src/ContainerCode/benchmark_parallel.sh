#!/usr/bin/env bash
# Run from Linux/WSL with Docker, Python 3 and jq installed.
# Example: BENCHMARK_DATA_DIR=/path/to/fixtures BENCHMARK_RUNS=1 BENCHMARK_WORKERS="2 8" bash benchmark_parallel.sh
# BENCHMARK_DATA_DIR must contain test_data.zip. Real MATLAB is always required.
set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
IMAGE="${BENCHMARK_IMAGE:-fbcsp-training:local}"
TEST_DATA_PATH="${BENCHMARK_DATA_DIR:-$SCRIPT_DIR/../../TestData}"
RUNS="${BENCHMARK_RUNS:-3}"
read -r -a workers_list <<< "${BENCHMARK_WORKERS:-1 2 3 4}"

for cmd in docker python3 jq mktemp; do
    command -v "$cmd" >/dev/null || { echo "Missing dependency: $cmd" >&2; exit 1; }
done
[[ "$RUNS" =~ ^[1-9][0-9]*$ ]] || { echo "BENCHMARK_RUNS must be a positive integer" >&2; exit 2; }
for workers in "${workers_list[@]}"; do
    [[ "$workers" =~ ^[1-9][0-9]*$ ]] || { echo "Invalid worker count: $workers" >&2; exit 2; }
done
[[ -f "$TEST_DATA_PATH/test_data.zip" ]] || { echo "Missing $TEST_DATA_PATH/test_data.zip" >&2; exit 1; }
TEST_DATA_PATH=$(cd -- "$TEST_DATA_PATH" && pwd)

# Keep generated EEG-derived artifacts out of the repository by default.
# Each invocation has a unique directory; never overwrite the historical CSV.
OUTPUT_ROOT="${BENCHMARK_OUTPUT_DIR:-${TMPDIR:-/tmp}}"
mkdir -p "$OUTPUT_ROOT"
RUN_DIR=$(mktemp -d "$OUTPUT_ROOT/fbcsp-benchmark.XXXXXXXX")
RUN_DIR=$(cd -- "$RUN_DIR" && pwd)
CSV_FILE="$RUN_DIR/benchmark_results.csv"
mkdir -p "$RUN_DIR/benchmark_logs" "$RUN_DIR/run_outputs"
printf 'label,parallel_enabled,workers,run_number,duration_ms,duration_s,log_file\n' > "$CSV_FILE"

now_ms() {
    python3 -c 'import time; print(time.monotonic_ns() // 1_000_000)'
}

echo "=== FBCSP Parallel Benchmark ==="
echo "Image: $IMAGE"
echo "Runs per configuration: $RUNS"
echo "Results: $RUN_DIR"
echo "Local host wall-clock measurements, not Fargate task timings."
echo "Run outputs can contain EEG-derived data. Do not commit them."

run_case() {
    local label="$1" enabled="$2" workers="$3"
    local total=0 min=0 max=0 i start_ms end_ms elapsed seconds
    for ((i=1; i<=RUNS; i++)); do
        local rel_log="benchmark_logs/${label}_run${i}.log"
        local run_output="$RUN_DIR/run_outputs/${label}_run${i}"
        mkdir -p "$run_output"
        echo "Running $label ($i/$RUNS)"
        start_ms=$(now_ms)
        if ! docker run --rm --network none \
            -e USER_ID=test-user \
            -e SESSION_ID=test-session \
            -e INPUT_FILE=test_data.zip \
            -e UPLOAD_BUCKET=dummy-upload \
            -e RESULTS_BUCKET=dummy-results \
            -e PARALLEL_ENABLED="$enabled" \
            -e PARALLEL_WORKERS="$workers" \
            -e LOCAL_SKIP_MATLAB=0 \
            -e LOCAL_COPY_OUTPUT=0 \
            -v "$TEST_DATA_PATH:/test_data:ro" \
            -v "$run_output:/app/output" \
            "$IMAGE" > "$RUN_DIR/$rel_log" 2>&1; then
            echo "ERROR: $label run $i failed; inspect $RUN_DIR/$rel_log" >&2
            exit 1
        fi
        end_ms=$(now_ms)
        if ! jq -e '.exitCode == 0 and .mock == false and (.outputFiles | length > 0)' "$run_output/manifest.json" >/dev/null; then
            echo "ERROR: $label run $i did not produce a successful real-training manifest" >&2
            exit 1
        fi
        elapsed=$((end_ms - start_ms))
        seconds=$(awk -v ms="$elapsed" 'BEGIN {printf "%.3f", ms/1000}')
        printf '%s,%s,%s,%s,%s,%s,%s\n' "$label" "$enabled" "$workers" "$i" "$elapsed" "$seconds" "$rel_log" >> "$CSV_FILE"
        total=$((total + elapsed))
        if [[ "$i" -eq 1 || "$elapsed" -lt "$min" ]]; then min="$elapsed"; fi
        if [[ "$elapsed" -gt "$max" ]]; then max="$elapsed"; fi
        echo "  ${seconds}s; log: $rel_log"
    done
    awk -v label="$label" -v sum="$total" -v n="$RUNS" -v min="$min" -v max="$max" \
        'BEGIN {printf "%s: avg=%.3fs min=%.3fs max=%.3fs\n", label, sum/n/1000, min/1000, max/1000}'
}

run_case serial 0 1
for workers in "${workers_list[@]}"; do
    run_case "parallel-$workers" 1 "$workers"
done
echo "Detailed results: $CSV_FILE"
echo "Per-run artifacts: $RUN_DIR/run_outputs/"
