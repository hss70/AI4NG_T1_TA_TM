"""Build the AI4NG training stack and optionally create an unexecuted CREATE change set.

Run from the uni-prod checkout with Python 3.8+, AWS CLI v2, SAM CLI and Node/npm.
Default mode only validates and builds locally. No operation executes a change set.
"""
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import uuid

ROOT = Path(__file__).resolve().parents[1]
ACCOUNT = "748752133403"
REGION = "eu-west-2"
STACK = "AI4NG-T1-Training-prod"
PROFILE = ["--profile", "bath", "--region", REGION]
TEMPLATE = "infra/trainingPipelineTemplate.yaml"
PACKAGED = ".aws-sam/bath-packaged.yaml"


def run(*args, capture=False, check=True):
    exe = shutil.which(args[0])
    if not exe:
        sys.exit("Missing executable " + args[0])
    return subprocess.run([exe, *args[1:]], cwd=ROOT, check=check,
                          capture_output=capture, text=True)


def aws(*args, warn_only=False):
    proc = run("aws", *args, *PROFILE, "--output", "json", "--no-cli-pager",
               "--no-cli-auto-prompt", capture=True, check=False)
    if proc.returncode:
        if warn_only:
            print("Warning for", args[1], proc.stderr.strip())
            return {}
        sys.exit(proc.stderr.strip() or "AWS CLI failed")
    return json.loads(proc.stdout)


def check_bath():
    identity = aws("sts", "get-caller-identity")
    prefix = "arn:aws:sts::" + ACCOUNT + ":assumed-role/AWSReservedSSO_DelegatedAdministrator_"
    if identity["Account"] != ACCOUNT or not identity["Arn"].startswith(prefix):
        sys.exit("Unexpected account or role for profile bath. Stopping.")
    exports = {x["Name"]: x["Value"] for x in aws("cloudformation", "list-exports")["Exports"]}
    expected = {
        "NetworkStack-VpcId": "vpc-0abec36b2050c00f0",
        "NetworkStack-PrivateSG": "sg-002928a87412016dc",
        "AI4NG-prod-SamArtifactBucketName": "ai4ng-prod-sam-artifacts-" + ACCOUNT,
        "AI4NG-prod-EEGUploadBucketName": "ai4ng-prod-eeg-upload-" + ACCOUNT,
        "AI4NG-prod-ClassifierECRRepositoryArn": "arn:aws:ecr:" + REGION + ":" + ACCOUNT + ":repository/ai4ng-prod-eeg-classifier",
        "AI4NG-prod-ClassifierECRRepositoryUri": ACCOUNT + ".dkr.ecr." + REGION + ".amazonaws.com/ai4ng-prod-eeg-classifier",
    }
    wrong = [k for k, v in expected.items() if exports.get(k) != v]
    if set(exports.get("NetworkStack-PrivateSubnetIds", "").split(",")) != {
        "subnet-065ab44a7f1f646b2", "subnet-0d7ca6d4d17d3784e"
    }:
        wrong.append("NetworkStack-PrivateSubnetIds")
    if wrong:
        sys.exit("Review missing or changed exports before packaging: " + ", ".join(wrong))
    if "AI4NG-prod-ProcessingStateMachineArn" in exports:
        sys.exit("A prod training workflow is already exported. Review it before any migration.")
    print("Matched the Bath deployment role, exports and existing research network.")
    image = aws("ecr", "describe-images", "--repository-name", "ai4ng-prod-eeg-classifier",
                "--image-ids", "imageTag=latest", "--query", "imageDetails[0].imageDigest",
                warn_only=True)
    if isinstance(image, str) and re.fullmatch(r"sha256:[0-9a-f]{64}", image):
        ref = "@" + image
        print("Preview pins the current latest classifier image to", image)
    else:
        ref = ":latest"
        print("No verified classifier digest. Preview uses :latest. Check the image before MI tests.")
    trainer = aws("lambda", "get-function-configuration", "--function-name", "ai4ng-prod-mvep-training",
                  "--query", "State", warn_only=True)
    print("mVEP trainer state:", trainer or "unverified. Deploy separately before mVEP training.")
    return expected["AI4NG-prod-SamArtifactBucketName"], ref


def preview(bucket, ref):
    run("sam", "package", "--template-file", ".aws-sam/build/template.yaml",
        "--s3-bucket", bucket, "--s3-prefix", STACK, "--output-template-file", PACKAGED, *PROFILE)
    if (ROOT / PACKAGED).stat().st_size > 51200:
        sys.exit("Packaged template exceeds the inline CloudFormation limit. No change set created.")
    result = aws("cloudformation", "create-change-set", "--stack-name", STACK,
                 "--change-set-name", "bath-preview-" + uuid.uuid4().hex[:12],
                 "--change-set-type", "CREATE", "--template-body", "file://" + PACKAGED,
                 "--capabilities", "CAPABILITY_NAMED_IAM", "--parameters",
                 "ParameterKey=Environment,ParameterValue=prod",
                 "ParameterKey=UploadRuleState,ParameterValue=DISABLED",
                 "ParameterKey=ClassifierImageRef,ParameterValue=" + ref,
                 "--tags", "Key=Project,Value=AI4NG", "Key=Environment,Value=prod")
    arn = result["Id"]
    print("Unexecuted change set:", arn, flush=True)
    run("aws", "cloudformation", "wait", "change-set-create-complete",
        "--change-set-name", arn, *PROFILE, "--no-cli-pager", check=False)
    desc = aws("cloudformation", "describe-change-set", "--change-set-name", arn)
    print("Status:", desc["Status"], desc.get("ExecutionStatus", ""), desc.get("StatusReason", ""))
    changes = [item["ResourceChange"] for item in desc.get("Changes", [])]
    for change in changes:
        print(change["Action"], change["LogicalResourceId"], change["ResourceType"])
    if desc["Status"] != "CREATE_COMPLETE" or desc.get("ExecutionStatus") != "AVAILABLE":
        sys.exit("Preview unavailable. Review the CloudFormation status above.")
    if not changes or any(c["Action"] != "Add" for c in changes):
        sys.exit("Unexpected change set. Review before continuing.")
    print("Preview only. No change set executed and no jobs submitted.")


def main():
    if sys.argv[1:] not in ([], ["--preview"]):
        sys.exit("Usage: python tools/preview_bath_training.py [--preview]")
    os.environ["SAM_CLI_TELEMETRY"] = "0"
    os.environ["AWS_EC2_METADATA_DISABLED"] = "true"
    run("sam", "validate", "--lint", "--template-file", TEMPLATE, "--region", REGION)
    run("sam", "build", "--template-file", TEMPLATE, "--region", REGION)
    if sys.argv[1:]:
        preview(*check_bath())
    else:
        print("Local build complete. --preview uploads SAM artifacts and creates a pending change set.")


if __name__ == "__main__":
    try:
        main()
    except subprocess.CalledProcessError as err:
        sys.exit("Stopped after " + str(err.cmd[1]) + " failed.")
