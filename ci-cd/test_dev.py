"""Deployment checks for the T1 pipeline. All AWS calls are simulated."""
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch

import yaml

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("setup_dev", HERE.parent / "tools/setup_bath_dev.py")
setup = importlib.util.module_from_spec(spec)
spec.loader.exec_module(setup)
template = yaml.load((HERE / "dev-bath.yaml").read_text(), Loader=yaml.BaseLoader)
resources = template["Resources"]
deploy = yaml.safe_load(resources["Deploy"]["Properties"]["Source"]["BuildSpec"])["phases"]["build"]["commands"][0]
sha = 'a' * 40


class DevTests(unittest.TestCase):
    def test_dev_only(self):
        stages = resources["Pipeline"]["Properties"]["Stages"]
        self.assertEqual([s["Name"] for s in stages], ["Source", "ScreenAndBuild", "DeployDev"])
        source = stages[0]["Actions"][0]["Configuration"]
        self.assertEqual(source["BranchName"], "uni-dev")
        self.assertEqual(template["Parameters"]["DetectChanges"]["Default"], "true")
        self.assertEqual(resources["Deploy"]["Properties"]["Environment"]["PrivilegedMode"], "false")
        for name in ("BuildRole", "DeployRole", "PipelineRole"):
            policy = json.dumps(resources[name]["Properties"]["Policies"]).lower()
            for denied in ("prod", "iam:put", "iam:create", "iam:attach", "iam:*", "s3:*"):
                self.assertNotIn(denied, policy)
        self.assertNotIn("cloudformation:", json.dumps(resources["BuildRole"]))
        self.assertNotIn("ecr:PutImage", json.dumps(resources["DeployRole"]))

    def test_template_summary_permission(self):
        statements = resources["DeployRole"]["Properties"]["Policies"][0]["PolicyDocument"]["Statement"]
        allowed = [s for s in statements if isinstance(s, dict) and "cloudformation:GetTemplateSummary" in s["Action"]]
        self.assertEqual(len(allowed), 1)
        self.assertEqual(allowed[0]["Resource"],
                         "arn:aws:cloudformation:${AWS::Region}:${AWS::AccountId}:stack/AI4NG-T1-Training-dev/*")

    def test_dev_resources(self):
        rules = resources["DeployRole"]["Properties"]["Policies"][0]["PolicyDocument"]["Statement"]
        flat = [s if isinstance(s, dict) else s[1] for s in rules]
        def targets(op):
            matches = [s["Resource"] for s in flat if op in s["Action"]]
            self.assertEqual(len(matches), 1)
            return matches[0]
        for op in ("batch:RegisterJobDefinition", "batch:DeregisterJobDefinition", "batch:UpdateComputeEnvironment", "batch:UpdateJobQueue", "ecs-tasks.amazonaws.com"):
            self.assertNotIn(op, json.dumps(flat))
        for op, count in [("sns:GetTopicAttributes", 2), ("logs:ListTagsForResource", 9),
                          ("dynamodb:UpdateTable", 3), ("iam:TagRole", 9)]:
            self.assertEqual(len(targets(op)), count)
            self.assertTrue(all("ai4ng-dev-" in arn for arn in targets(op)))
        for s in flat:
            self.assertTrue(s["Resource"])
            if s["Resource"] == "*":
                self.assertTrue(all(":Describe" in op for op in s["Action"]))

    def test_split(self):
        self.assertEqual(resources["Pipeline"]["Condition"], "Processing")
        self.assertEqual(resources["DockerPipeline"]["Condition"], "StartPipeline")
        for name in ("Pipeline","DockerPipeline"):
            props = resources[name]["Properties"]
            self.assertEqual(props["Stages"][0]["Actions"][0]["Configuration"]["DetectChanges"], "false")
            self.assertIn("uni-dev", str(props["Triggers"]))
            self.assertEqual("src/ContainerCode/**" in str(props["Triggers"]), name=="DockerPipeline")
        self.assertEqual(len(resources["DockerPipeline"]["Properties"]["Stages"]), 2)
        self.assertNotIn("cloudformation:",str(resources["DockerRole"]))
        self.assertNotIn("ecr:PutImage",str(resources["BuildRole"]))
        self.assertNotIn("docker build",(HERE/"buildspec-processing-dev.yml").read_text())
        self.assertIn("ProcessingEnabled=false",Path(setup.__file__).read_text())

    def test_preflight(self):
        net = {"NetworkStack-PrivateSG": "sg", "NetworkStack-PrivateSubnetIds": "a,b"}
        self.assertEqual(setup.prerequisites(net), (True, True))
        for k in ("AI4NG-dev-EEGUploadBucketName", "AI4NG-dev-ClassifierECRRepositoryUri"):
            with self.assertRaises(SystemExit):
                setup.prerequisites({**net, k: "ai4ng-prod"})

    def test_resolve_windows_launcher(self):
        launcher = r"C:\Program Files\Amazon\AWS SAM CLI\bin\sam.cmd"
        with patch.object(setup.shutil, "which", return_value=launcher), \
             patch.object(setup.subprocess, "run", return_value=subprocess.CompletedProcess(
                 [launcher, "--version"], 0, stdout="SAM CLI version", stderr="")) as launch:
            self.assertEqual(setup.run("sam", "--version", output=True), "SAM CLI version")
            self.assertEqual(launch.call_args.args[0], [launcher, "--version"])

    def test_missing_launcher(self):
        with patch.object(setup.shutil, "which", return_value=None):
            with self.assertRaisesRegex(SystemExit, "Cannot find sam on PATH"):
                setup.run("sam", "--version")

    def test_read_only_preflight_checks_tools(self):
        with patch.object(setup, 'aws', side_effect=[{"Account": setup.ACCOUNT}, {"Exports": []}]), \
             patch.object(setup, 'connection', return_value='ConnectionArn=example'), \
             patch.object(setup, 'prerequisites', return_value=(True, True)), \
             patch.object(setup, 'stack', return_value=None), patch.object(setup, 'deploy') as create, \
             patch.object(setup, 'run', side_effect=['uni-dev', '', sha, sha]+[None]*4) as run, \
             patch('sys.argv', ['setup_bath_dev.py']):
            setup.main()
            create.assert_not_called()
            self.assertEqual([c.args for c in run.call_args_list[-4:]],
                             [(name, "--version") for name in ("aws", "sam", "node", "npm")])

    def test_bootstrap_runtime_template_uploaded_to_dev_bucket(self):
        with patch.object(setup, "run") as run:
            setup.deploy(setup.APP, ".aws-sam/dev.yaml", "Environment=dev")
            args = run.call_args.args
            self.assertEqual(args[args.index("--s3-bucket")+1], setup.BUCKET)
            self.assertEqual(args[args.index("--s3-prefix")+1], "bootstrap/templates")
            setup.deploy(setup.CI, "ci-cd/dev-bath.yaml", "EnablePipeline=false")
            self.assertNotIn("--s3-bucket", run.call_args.args)

    def test_bootstrap_order(self):
        with patch.object(setup, 'aws', side_effect=[{"Account": setup.ACCOUNT}, {"Exports": []}]), \
             patch.object(setup, 'connection', return_value='ConnectionArn=example'), \
             patch.object(setup, 'prerequisites', return_value=(True,True)), \
             patch.object(setup, 'stack', return_value=None), patch.object(setup,'deploy') as create, \
             patch.object(setup,'run',side_effect=['uni-dev','',sha,sha]+[None]*7), \
             patch('sys.argv', ['setup_bath_dev.py','--apply']):
            setup.main()
            self.assertEqual([c.args[0] for c in create.call_args_list],
                             [setup.FOUNDATION,setup.CI,setup.APP,setup.CI])
            self.assertIn('EnablePipeline=false',create.call_args_list[1].args)
            self.assertIn('DetectChanges=true',create.call_args_list[-1].args)

    def simulate(self, account=setup.ACCOUNT, rev=sha, image='@sha256:'+'b'*64, env='dev', role=None, resource="AWS::Lambda::Function", empty=False):
        with tempfile.TemporaryDirectory() as temp:
            p=Path(temp)
            (p/'candidate.json').write_text(json.dumps(dict(revision=rev,image=":latest")))
            fake = """aws() {
              case "$1 $2" in
                'sts get-caller-identity') echo "$ACCOUNT" ;;
                'cloudformation describe-stacks') echo "$STACK" ;;
                's3 cp') : ;;
                'cloudformation create-change-set') echo "$*" > request; echo test-plan ;;
                'cloudformation wait') if [[ "$3" == change-set-create-complete && "$EMPTY" == True ]]; then return 1; fi ;;
                'cloudformation describe-change-set') if [[ "$EMPTY" == True ]]; then echo "No updates are to be performed"; else echo "$PLAN"; fi ;;
                'cloudformation execute-change-set') cat request > invoked ;;
                'cloudformation delete-change-set') echo empty > invoked ;;
                *) exit 9 ;;
              esac
            }
"""
            stack=dict(RoleARN=role,StackStatus="UPDATE_COMPLETE",Tags=[dict(Key="Environment",Value=env),dict(Key="T1DevSetup",Value="v1"),dict(Key="Project",Value="AI4NG")],Parameters=[dict(ParameterKey="Environment",ParameterValue=env),dict(ParameterKey="UploadRuleState",ParameterValue="DISABLED"),dict(ParameterKey="ClassifierImageRef",ParameterValue=image)])
            plan=dict(StackName=setup.APP,ExecutionStatus="AVAILABLE",Parameters=[dict(ParameterKey="ClassifierImageRef",UsePreviousValue=True)],Changes=[dict(ResourceChange=dict(ResourceType=resource,LogicalResourceId="Example"))])
            result=subprocess.run(['bash','-c', fake+deploy],cwd=p,capture_output=True,
                env=dict(os.environ, AWS_DEFAULT_REGION=setup.REGION, ACCOUNT=account,
                         PLAN=json.dumps(plan), EMPTY=str(empty), CODEBUILD_BUILD_NUMBER="12", STACK=json.dumps(stack), ARTIFACT_BUCKET=setup.BUCKET, AI4NG_SOURCE_SHA=sha))
            if result.returncode:
                self.assertFalse((p/'invoked').exists())
                return None
            if b"manual Bath SSO review of test-plan" in result.stdout:
                self.assertFalse((p/'invoked').exists())
                return 'REVIEW'
            return (p/'invoked').read_text()

    def test_workflow_review(self):
        self.assertEqual(self.simulate(resource="AWS::StepFunctions::StateMachine"),"REVIEW")
        self.assertIn('packages/processing', (HERE/'buildspec-processing-dev.yml').read_text())
        self.assertIn('T1_PLAN', resources["Deploy"]["Properties"]["Source"]["BuildSpec"])

    def test_allowed(self):
        args=self.simulate()
        self.assertIn('--stack-name AI4NG-T1-Training-dev',args)
        self.assertIn('"ParameterKey":"ClassifierImageRef","UsePreviousValue":true',args)
        self.assertIn('T1DevSetup',args)
        self.assertEqual(self.simulate(empty=True).strip(),"empty")
        self.assertIsNone(self.simulate(resource="AWS::Batch::JobDefinition"))

    def test_rejected(self):
        for kwargs in [dict(account='wrong'),dict(rev='0'*40),dict(image=':latest'),dict(env='prod'),dict(role='unexpected')]:
            with self.subTest(**kwargs):
                self.assertIsNone(self.simulate(**kwargs))

    def test_shell(self):
        for file in ('buildspec-processing-dev.yml','buildspec-docker-dev.yml'):
          for phase in yaml.safe_load((HERE/file).read_text())["phases"].values():
            subprocess.run(['bash','-n'],input='\n'.join(phase['commands']),text=True,check=True)


if __name__ == "__main__":
    unittest.main()
