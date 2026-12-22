"""Create an unexecuted update using existing production parameters."""
import json
import os
from pathlib import Path
import re
import subprocess
import time
import sys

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


FUNCTIONS = {"AdminRetriggerLambda", "ClassifierProcessorLambda", "ManifestProcessorLambda",
             "ResultsMetadataLambda", "S3EventProcessorLambda", "SessionRouterLambda"}
WORKFLOW = "ProcessingStateMachine"
ARN_INPUTS = {name + ".Arn" for name in FUNCTIONS - {"AdminRetriggerLambda", "S3EventProcessorLambda"}}
TYPES = {name: "AWS::Lambda::Function" for name in FUNCTIONS}
TYPES.update(ProcessingStateMachine="AWS::StepFunctions::StateMachine",
             EEGStepFunctionRole="AWS::IAM::Role", S3UploadEventRule="AWS::Events::Rule",
             S3EventLambdaPermission="AWS::Lambda::Permission")
EDGES = {
    ("EEGStepFunctionRole", "Policies"): ARN_INPUTS,
    ("S3UploadEventRule", "Targets"): {"S3EventProcessorLambda.Arn"},
    ("S3EventLambdaPermission", "FunctionName"): {"S3EventProcessorLambda.Arn"},
    ("S3EventLambdaPermission", "SourceArn"): {"S3UploadEventRule.Arn"},
    (WORKFLOW, "DefinitionSubstitutions"): ARN_INPUTS,
    (WORKFLOW, "RoleArn"): {"EEGStepFunctionRole.Arn"},
}


def check_plan(result):
    require(result.get("StackName") == STACK and result.get("Status") == "CREATE_COMPLETE"
            and result.get("ExecutionStatus") == "AVAILABLE" and not result.get("NextToken"),
            "Expected a complete, available T1 preview.")
    changes = [x["ResourceChange"] for x in result["Changes"]]
    names = {c["LogicalResourceId"] for c in changes}
    direct = set()
    for c in changes:
        name = c["LogicalResourceId"]
        print(name, c["Action"], c.get("Replacement"), c.get("Scope"))
        for d in c.get("Details", []):
            print("  ", d["Target"].get("Name"), d.get("Evaluation"), d.get("ChangeSource"),
                  d.get("CausingEntity"), d["Target"].get("RequiresRecreation"))
    require(len(changes) == len(names), "Duplicate resources.")
    for c in changes:
        name = c["LogicalResourceId"]
        replacements = {"False", "Conditional"} if name == "S3EventLambdaPermission" else {"False"}
        require(c["Action"] == "Modify" and name in TYPES and c["ResourceType"] == TYPES[name]
                and c.get("Scope") == ["Properties"] and c.get("Replacement") in replacements
                and c.get("Details"), "Unexpected resource or replacement: " + name)
        for d in c["Details"]:
            target = d["Target"]
            prop = target.get("Name")
            reason = "Review separately: " + name + "." + str(prop)
            require(target.get("Attribute") == "Properties", reason)
            if d.get("Evaluation") == "Static":
                require(d.get("ChangeSource") == "DirectModification" and not d.get("CausingEntity")
                        and target.get("RequiresRecreation") == "Never"
                        and ((name in FUNCTIONS and prop == "Code") or
                             (name == WORKFLOW and prop == "DefinitionS3Location")), reason)
                direct.add(name)
            else:
                cause = d.get("CausingEntity")
                require(d.get("Evaluation") == "Dynamic" and d.get("ChangeSource") == "ResourceAttribute"
                        and cause in EDGES.get((name, prop), set()) and cause.split(".")[0] in names, reason)
    require(direct, "No direct code or workflow artifact change found.")
    if any(c.get("Replacement") == "Conditional" for c in changes):
        print("Conditional Lambda permission replacement. Inspect the processed templates before release.")


def check_existing(arn):
    import yaml
    import copy
    require(arn.startswith("arn:aws:cloudformation:eu-west-2:748752133403:changeSet/bath-t1-"),
            "Expected a Bath T1 change set ARN.")
    result = cf("describe-change-set", "--profile", "bath", "--change-set-name", arn)
    require(result.get("ChangeSetId") == arn, "Unexpected change set.")
    check_plan(result)
    live = cf("describe-stacks", "--profile", "bath")["Stacks"][0]
    params = {x["ParameterKey"]: x["ParameterValue"] for x in live["Parameters"]}
    proposed = {x["ParameterKey"]: x for x in result["Parameters"]}
    require(set(proposed) == set(params) and params.get("Environment") == "prod"
            and all(proposed[k].get("UsePreviousValue") is True or
                    proposed[k].get("ParameterValue") == v for k, v in params.items()),
            "Stack parameters differ. Review separately.")
    require(not result.get("RoleARN") and not live.get("RoleARN"), "Review execution role.")

    def template(*extra):
        body = cf("get-template", "--profile", "bath", "--template-stage", "Processed", *extra)["TemplateBody"]
        return yaml.safe_load(body) if isinstance(body, str) else body

    before = template()
    after = template("--change-set-name", arn)
    expected = copy.deepcopy(before)
    revision = result["Description"].removeprefix("Review T1 processing ")
    require(re.fullmatch("[0-9a-f]{40}", revision), "Unexpected source revision.")
    for name in sorted(FUNCTIONS | {WORKFLOW}):
        key = "DefinitionS3Location" if name == WORKFLOW else "Code"
        props = expected["Resources"][name]["Properties"]
        new = after["Resources"][name]["Properties"][key]
        if props[key] == new:
            continue
        prefix = "S3" if key == "Code" else ""
        require(set(new) == {prefix + "Bucket", prefix + "Key"}
                and new[prefix + "Bucket"] == "ai4ng-prod-sam-artifacts-748752133403"
                and new[prefix + "Key"].startswith(STACK + "/ci/" + revision + "/"),
                "Unexpected artifact location for " + name)
        props[key] = new
        print("Artifact reference changed:", name)
    for name in sorted(set(expected["Resources"]) | set(after["Resources"])):
        if expected["Resources"].get(name) != after["Resources"].get(name):
            print("Additional processed template difference:", name)
    require(json.dumps(expected, sort_keys=True) == json.dumps(after, sort_keys=True),
            "Additional template differences. Do not execute.")
    print("Only artifact references differ in the processed templates. No changes executed.")


def main():
    import yaml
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
            check_plan(result)
            RESULT.write_text(arn)
            return
        time.sleep(4)
    raise SystemExit("Timed out waiting for preview.")


if __name__ == "__main__":
    if len(sys.argv) == 3 and sys.argv[1] == "--check-existing":
        check_existing(sys.argv[2])
    elif len(sys.argv) == 1:
        main()
    else:
        raise SystemExit("Usage: preview_training.py [--check-existing ARN]")
