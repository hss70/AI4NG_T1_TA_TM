"""Create an unexecuted update using existing production parameters."""
import json
import os
from pathlib import Path
import re
import subprocess
import time
import yaml

STACK = "AI4NG-T1-Training-prod"
PACKAGED = Path(".aws-sam/packaged.yaml")
RESULT = Path(".aws-sam/preview.txt")


def require(ok, message):
    if not ok:
        raise SystemExit(message)


def cf(op, *args):
    return json.loads(subprocess.check_output([
        "aws", "cloudformation", op, "--stack-name", STACK, *args,
        "--region", "eu-west-2", "--output", "json", "--no-cli-pager"]))


def main():
    rev = os.environ["AI4NG_SOURCE_SHA"]
    require(re.fullmatch("[a-f0-9]{40}", rev) and rev == os.environ["CODEBUILD_RESOLVED_SOURCE_VERSION"],
            "Review source revision.")
    stack = cf("describe-stacks")["Stacks"][0]
    require(stack["StackStatus"] in ("CREATE_COMPLETE", "UPDATE_COMPLETE") and not stack.get("RoleARN"),
            "Review stack status or execution role.")
    params = {x["ParameterKey"]: x["ParameterValue"] for x in stack["Parameters"]}
    require(params.get("Environment") == "prod" and params.get("UploadRuleState") in ("ENABLED", "DISABLED")
            and params.get("MiExecutionProfile") in ("serial", "parallel-2", "parallel-8")
            and re.fullmatch("@sha256:[a-f0-9]{64}", params.get("ClassifierImageRef", "")),
            "Review production parameters and pinned classifier.")
    require(PACKAGED.stat().st_size <= 51200, "Packaged template exceeds inline limit.")
    doc = yaml.load(PACKAGED.read_text(encoding="utf-8"), Loader=yaml.BaseLoader)
    require(set(doc["Parameters"]) == set(params), "Parameter list changed. Review separately.")
    name = "bath-t1-" + rev[:12] + "-" + os.environ["CODEBUILD_BUILD_NUMBER"]
    arn = cf("create-change-set", "--change-set-type", "UPDATE", "--change-set-name", name,
             "--template-body", "file://" + str(PACKAGED), "--capabilities", "CAPABILITY_NAMED_IAM",
             "--description", "Review T1 processing " + rev, "--parameters",
             *["ParameterKey=" + k + ",UsePreviousValue=true" for k in sorted(params)])["Id"]
    print("Unexecuted preview", arn, flush=True)
    for _ in range(90):
        result = cf("describe-change-set", "--change-set-name", arn)
        if result["Status"] == "FAILED":
            reason = result.get("StatusReason", "")
            if "didn't contain changes" in reason or "No updates are to be performed" in reason:
                RESULT.write_text("NO_CHANGES")
                return
            raise SystemExit(reason or "Preview failed.")
        if result["Status"] == "CREATE_COMPLETE":
            require(result["ExecutionStatus"] == "AVAILABLE", "Preview unavailable.")
            changes = [c["ResourceChange"] for c in result["Changes"]]
            for c in changes:
                print(c["Action"], c["LogicalResourceId"], c.get("Replacement"), c.get("Scope"))
            require(changes and all(c["Action"] == "Modify" and c.get("Replacement") == "False"
                                    and c["ResourceType"] in ("AWS::Lambda::Function", "AWS::StepFunctions::StateMachine")
                                    for c in changes), "Review infrastructure changes separately. Do not execute.")
            RESULT.write_text(arn)
            return
        time.sleep(4)
    raise SystemExit("Timed out waiting for preview.")


if __name__ == "__main__":
    main()
