"""Provision the isolated T1 dev stack once. Defaults to read-only preflight."""
import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
ACCOUNT = "748752133403"
REGION = "eu-west-2"
CI = "AI4NG-T1-CI-dev"
APP = "AI4NG-T1-Training-dev"
FOUNDATION = "AI4NG-T1-Foundation-dev"
BUCKET = "ai4ng-t1-dev-artifacts-" + ACCOUNT
REPO = "ai4ng-dev-eeg-classifier"
PROFILE = ["--profile", "bath", "--region", REGION, "--no-cli-pager"]


def require(test, message):
    if not test:
        sys.exit(message)


def execute(*cmd, capture_output=False):
    # Windows CreateProcess does not search PATHEXT for .cmd/.bat launchers.
    # Resolve the installed executable (SAM and npm may be command scripts).
    executable = shutil.which(cmd[0])
    require(executable, f"Cannot find {cmd[0]} on PATH. Check the installation in this terminal.")
    try:
        return subprocess.run([executable, *cmd[1:]], cwd=ROOT, text=True,
                              capture_output=capture_output)
    except OSError as exc:
        sys.exit(f"Cannot launch {cmd[0]} at {executable}: {exc}")


def run(*cmd, output=False):
    r = execute(*cmd, capture_output=output)
    if r.returncode:
        sys.exit(r.stderr if output else f"{cmd[0]} failed")
    return r.stdout.strip() if output else None


def aws(*args):
    return json.loads(run("aws", *args, *PROFILE, "--output", "json", output=True))


def stack(name):
    r = execute("aws", "cloudformation", "describe-stacks", "--stack-name", name,
                *PROFILE, "--output", "json", capture_output=True)
    if r.returncode:
        if "ValidationError" in r.stderr and "does not exist" in r.stderr:
            return None
        sys.exit(r.stderr)
    item = json.loads(r.stdout)["Stacks"][0]
    require(item["StackStatus"] in ("CREATE_COMPLETE", "UPDATE_COMPLETE", "UPDATE_ROLLBACK_COMPLETE")
            and not item.get("RoleARN"), f"Review {name}: {item['StackStatus']}, role={item.get('RoleARN')}")
    require(any(t["Key"] == "T1DevSetup" and t["Value"] == "v1" for t in item.get("Tags", [])),
            f"Existing stack {name} was not provisioned by this setup. Review before adopting.")
    return {p["ParameterKey"]: p["ParameterValue"] for p in item.get("Parameters", [])}


def batch_targets():
    live = aws("cloudformation", "describe-stacks", "--stack-name", APP)["Stacks"][0]
    outputs = {o["OutputKey"]: o["OutputValue"] for o in live.get("Outputs", [])}
    result = []
    for key, param, kind in [("EEGComputeEnvironmentArn", "DevComputeArn", "compute-environment"),
                             ("EEGJobQueueArn", "DevQueueArn", "job-queue")]:
        arn = outputs.get(key, "")
        require(re.fullmatch(f"arn:aws:batch:{REGION}:{ACCOUNT}:{kind}/[A-Za-z0-9_-]+", arn),
                "Review dev stack output " + key)
        result.append(param + "=" + arn)
    return result


def deploy(name, path, *params):
    require(name in (CI, APP, FOUNDATION), "Unexpected stack")
    # The packaged SAM template can exceed CloudFormation's inline 51,200 byte limit.
    # The CI stack creates the dedicated dev bucket before the application is deployed.
    via_s3 = ["--s3-bucket", BUCKET, "--s3-prefix", "bootstrap/templates"] if name == APP else []
    run("aws", "cloudformation", "deploy", "--stack-name", name, "--template-file", path,
        *via_s3, "--capabilities", "CAPABILITY_NAMED_IAM", "--parameter-overrides", *params,
        "--tags", "T1DevSetup=v1", "Environment=dev", "Project=AI4NG",
        "--no-fail-on-empty-changeset", *PROFILE)


def connection(explicit):
    if not explicit:
        pipeline = aws("codepipeline", "get-pipeline", "--name", "AI4NG-T1Docker-prod")["pipeline"]
        sources = [a["configuration"] for stage in pipeline["stages"] for a in stage["actions"]
                   if a["actionTypeId"]["category"] == "Source" and
                   a["configuration"].get("FullRepositoryId") == "hss70/AI4NG_T1_TA_TM"]
        require(len(sources) == 1, "Supply --connection-arn for the T1 GitHub connection.")
        explicit = sources[0]["ConnectionArn"]
    require(re.fullmatch(f"arn:aws:(codeconnections|codestar-connections):{REGION}:{ACCOUNT}:connection/[A-Za-z0-9-]+", explicit),
            "Expected a Bath connection in London")
    c = aws("codeconnections", "get-connection", "--connection-arn", explicit)["Connection"]
    require(c["ConnectionStatus"] == "AVAILABLE" and c["ProviderType"] == "GitHub", "Check the GitHub connection")
    return "ConnectionArn=" + explicit


def prerequisites(exports):
    for name in ("NetworkStack-PrivateSG", "NetworkStack-PrivateSubnetIds"):
        require(exports.get(name), "Missing " + name)
    repo = {
        "AI4NG-dev-ClassifierECRRepositoryArn": f"arn:aws:ecr:{REGION}:{ACCOUNT}:repository/{REPO}",
        "AI4NG-dev-ClassifierECRRepositoryUri": f"{ACCOUNT}.dkr.ecr.{REGION}.amazonaws.com/{REPO}"}
    upload = {"AI4NG-dev-EEGUploadBucketName": "ai4ng-dev-eeg-upload-" + ACCOUNT}
    for group in (repo, upload):
        if set(group) & set(exports):
            require(all(exports.get(k) == v for k, v in group.items()), "Review incomplete or unexpected dev exports")
    return not set(repo).intersection(exports), not set(upload).intersection(exports)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--connection-arn")
    parser.add_argument("--apply", action="store_true", help="Create dev resources and start the first build")
    args = parser.parse_args()
    require(aws("sts", "get-caller-identity")["Account"] == ACCOUNT, "Wrong AWS account")
    conn = connection(args.connection_arn)
    exports = {x["Name"]: x["Value"] for x in aws("cloudformation", "list-exports")["Exports"]}
    repo, upload = prerequisites(exports)
    ci, app = stack(CI), stack(APP)
    if app is not None:
        require(app.get("Environment") == "dev" and app.get("UploadRuleState") == "DISABLED",
                "Review existing dev stack parameters")
    if ci is not None:
        require(ci.get("ConnectionArn") == conn.split("=", 1)[1], "Unexpected existing connection")
    if repo or upload:
        require(stack(FOUNDATION) is None, "Review missing dev exports from the existing foundation")
    print(f"Bath {REGION}. Create ECR={repo}, upload bucket={upload}, runtime={app is None}, CI={ci is None}.")
    print("Existing CI stacks are updated. Automatic uni-dev builds will be enabled.")
    require(run("git", "branch", "--show-current", output=True) == "uni-dev", "Use uni-dev")
    require(not run("git", "status", "--porcelain", output=True), "Use a clean checkout")
    remote = run("git", "ls-remote", "origin", "refs/heads/uni-dev", output=True)
    require(remote and remote.split()[0] == run("git", "rev-parse", "HEAD", output=True), "Sync with remote uni-dev")
    for cmd in ("aws", "sam", "node", "npm"):
        run(cmd, "--version")
    if not args.apply:
        print("Read-only preflight completed. Use --apply to provision.")
        return
    template = "infra/trainingPipelineTemplate.yaml"
    run("sam", "validate", "--lint", "-t", template, "--region", REGION, "--profile", "bath")
    if app is None:
        run("sam", "build", "-t", template, "--region", REGION, "--profile", "bath")
    if repo or upload:
        deploy(FOUNDATION, "ci-cd/dev-foundation.yaml", "CreateRepository=" + str(repo).lower(),
               "CreateUpload=" + str(upload).lower())
    if ci is None:
        # Both Batch statements are absent until StartPipeline is true.
        prefix = f"arn:aws:batch:{REGION}:{ACCOUNT}:"
        deploy(CI, "ci-cd/dev-bath.yaml", conn, "EnablePipeline=false",
               "DevComputeArn=" + prefix + "compute-environment/unused-bootstrap",
               "DevQueueArn=" + prefix + "job-queue/unused-bootstrap")
    if app is None:
        run("sam", "package", "-t", ".aws-sam/build/template.yaml", "--s3-bucket", BUCKET,
            "--s3-prefix", "bootstrap", "--output-template-file", ".aws-sam/dev.yaml",
            "--profile", "bath", "--region", REGION)
        deploy(APP, ".aws-sam/dev.yaml", "Environment=dev", "UploadRuleState=DISABLED",
               "MiExecutionProfile=parallel-8", "ClassifierImageRef=:latest")
    deploy(CI, "ci-cd/dev-bath.yaml", conn, "EnablePipeline=true", "DetectChanges=true", *batch_targets())
    print("Check AI4NG-T1-dev in CodePipeline. Wait for DeployDev and a pinned digest before testing.")


if __name__ == "__main__":
    os.environ["SAM_CLI_TELEMETRY"] = "0"
    main()
