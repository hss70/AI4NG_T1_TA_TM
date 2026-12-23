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
        self.assertEqual(targets("batch:UpdateComputeEnvironment"), "DevComputeArn")
        self.assertEqual(targets("batch:UpdateJobQueue"), "DevQueueArn")
        for op, count in [("sns:GetTopicAttributes", 2), ("logs:ListTagsForResource", 9),
                          ("dynamodb:UpdateTable", 3), ("iam:TagRole", 9)]:
            self.assertEqual(len(targets(op)), count)
            self.assertTrue(all("ai4ng-dev-" in arn for arn in targets(op)))
        for s in flat:
            self.assertTrue(s["Resource"])
            if s["Resource"] == "*":
                self.assertTrue(all(":Describe" in op for op in s["Action"]))

    def test_batch_arns(self):
        prefix = "arn:aws:batch:eu-west-2:748752133403:"
        outputs = [{"OutputKey": "EEGComputeEnvironmentArn", "OutputValue": prefix+"compute-environment/ce"},
                   {"OutputKey": "EEGJobQueueArn", "OutputValue": prefix+"job-queue/q"}]
        with patch.object(setup, "aws", return_value={"Stacks":[{"Outputs":outputs}]}):
            self.assertEqual(setup.batch_targets(), ["DevComputeArn="+outputs[0]["OutputValue"],
                                                     "DevQueueArn="+outputs[1]["OutputValue"]])
            for invalid in ["*", prefix+"compute-environment/*", "arn:aws:batch:eu-west-2:111111111111:compute-environment/ce"]:
                outputs[0]["OutputValue"] = invalid
                with self.assertRaises(SystemExit):
                    setup.batch_targets()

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

    @patch.object(setup, "batch_targets", return_value=["DevComputeArn=ce","DevQueueArn=q"])
    def test_bootstrap_order(self, targets):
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

    def simulate(self, account=setup.ACCOUNT, rev=sha, image='@sha256:'+'b'*64, env='dev', role=None):
        with tempfile.TemporaryDirectory() as temp:
            p=Path(temp)
            (p/'candidate.json').write_text(json.dumps(dict(revision=rev,image=image)))
            fake = """aws() {
              case "$1 $2" in
                'sts get-caller-identity') echo "$ACCOUNT" ;;
                'cloudformation describe-stacks') echo "$STACK" ;;
                'cloudformation deploy') echo "$*" > invoked ;;
                *) exit 9 ;;
              esac
            }
"""
            stack=dict(RoleARN=role,StackStatus="UPDATE_COMPLETE",Tags=[dict(Key="Environment",Value=env),dict(Key="T1DevSetup",Value="v1"),dict(Key="Project",Value="AI4NG")],Parameters=[dict(ParameterKey="Environment",ParameterValue=env)])
            result=subprocess.run(['bash','-c', fake+deploy],cwd=p,capture_output=True,
                env=dict(os.environ, AWS_DEFAULT_REGION=setup.REGION, ACCOUNT=account,
                         STACK=json.dumps(stack), ARTIFACT_BUCKET=setup.BUCKET, AI4NG_SOURCE_SHA=sha))
            if result.returncode:
                self.assertFalse((p/'invoked').exists())
                return None
            return (p/'invoked').read_text()

    def test_allowed(self):
        args=self.simulate()
        for flag in ['--tags Environment=dev T1DevSetup=v1 Project=AI4NG', '--stack-name AI4NG-T1-Training-dev', 'Environment=dev', 'UploadRuleState=DISABLED',
                     'ClassifierImageRef=@sha256:'+'b'*64]:
            self.assertIn(flag,args)

    def test_rejected(self):
        for kwargs in [dict(account='wrong'),dict(rev='0'*40),dict(image=':latest'),dict(env='prod'),dict(role='unexpected')]:
            with self.subTest(**kwargs):
                self.assertIsNone(self.simulate(**kwargs))

    def test_shell(self):
        for phase in yaml.safe_load((HERE/'buildspec-dev.yml').read_text())["phases"].values():
            subprocess.run(['bash','-n'],input='\n'.join(phase['commands']),text=True,check=True)


if __name__ == "__main__":
    unittest.main()
