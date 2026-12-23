# T1 release screening

Use `uni-dev` for integration. Open a pull request from `uni-dev` into
`uni-prod` and review the exact diff, including build scripts and binary
changes. Keep fixes on the dev branch until the candidate passes.

## Automatic Bath dev deployment

From a clean clone of hss70/AI4NG_T1_TA_TM with Git, AWS CLI v2, SAM CLI,
Node 22, npm and Python 3.10+ available, run the following once in PowerShell.
The first Python command is read-only. The second provisions AWS resources
and starts a billable build.

```powershell
git switch uni-dev
git pull --ff-only origin uni-dev
aws sso login --profile bath
python tools/setup_bath_dev.py
python tools/setup_bath_dev.py --apply
aws codepipeline get-pipeline-state --name AI4NG-T1-dev --profile bath --region eu-west-2 --query "stageStates[].[stageName,latestExecution.status]" --output table
```

The setup reads the GitHub connection from AI4NG-T1Docker-prod. If the account
uses a different pipeline, supply `--connection-arn` on both commands. It checks
the Bath account, London region, existing network exports and names of any dev
ECR or upload exports. It creates missing dev ECR and upload resources, plus a
dedicated artifact bucket, CI roles and the AI4NG-T1-Training-dev stack. It refuses
to adopt unrecognised stacks. A new dev stack starts with uploads disabled and
a placeholder image tag. Do not submit jobs until DeployDev succeeds with a
pinned image. Use synthetic sessions only. No production resource is required
as a fallback for missing dev data. MVEP requires the separate
ai4ng-dev-mvep-training Lambda.

Each push to uni-dev queues a release. The build runs synthetic tests, validates
SAM, packages the Lambda and workflow artifacts, and smoke-tests the image.
The deploy project checks the account, stack ownership, revision and digest.
It passes the existing stack tags into CloudFormation and automatically applies
the change set, including infrastructure updates within the dev role's scope.
The role has permissions for named T1 dev resources and the Batch environment
and queue ARNs read from the dev stack outputs. It cannot edit IAM policies or
create roles. Rerun setup after changes to CI, role scope or Batch physical IDs.
The first build on the previous CI definition stops before deployment until
setup updates the project. The PowerShell bootstrap retries a failed execution.
If the stack is in UPDATE_ROLLBACK_FAILED, inspect recent events and continue
rollback under the Bath profile without skipping resources. Wait for
UPDATE_ROLLBACK_COMPLETE before rerunning setup. Dev
uses parallel-8 on the shared Bath network. Check Batch capacity and Fargate
quotas before running benchmarks alongside a study.

To pause new runs, update the CI stack with DetectChanges=false. Review any
queued executions separately. To roll back a routine dev release, revert the
change on uni-dev and verify the new DeployDev execution.

## Before merging

1. Run `bash ci-cd/screen.sh` on Linux with Node 22, Python 3, jq, zip and
   unzip. The suite uses mock AWS and MATLAB commands and synthetic ZIPs.
   Lint the SAM and pipeline templates with cfn-lint in eu-west-2.
2. In an isolated dev stack, run a synthetic MI session through Batch and
   an MVEP session through Lambda. Verify user/session IDs, channel selection,
   output files, classifier download and error handling. Check that NF skips
   training. Use dev buckets, queues, tables and notifications exclusively.
   Keep participant data and identifiers out of GitHub and test logs.
3. Attach the tested commit, dev run IDs, results and rollback revision to
   the review. Repeat after a change. Require the T1 screening check and
   pull requests on uni-prod in GitHub rules, with direct pushes restricted.

## Bath release

A merge may start CodePipeline. Check the exact revision before approving
the privileged classifier build. Its output is a candidate image only.
Record the digest from ECR. Check the running Batch job definition uses
the previously approved digest before making any production changes.

The training pipeline packages a preview only. Its routine review allows
code updates with existing parameters. The initial benchmark resources,
template rules or a digest change need separate infrastructure review.
Keep the current upload setting, profile and data resources intact. Reject
unexpected IAM, replacement, deletion, routing or participant data changes.

Schedule activation outside active sessions. Check Step Functions executions
and queued or running Batch jobs first. Record the existing stack parameters,
job definition, previous digest and known-good source revision. Review the
exact change set and approve activation separately. Smoke-test with a
synthetic account. If checks fail, stop promotion and restore the prior
reviewed template, Lambda artifacts and digest via a reviewed change set.
Reverting Git alone does not restore a running stack.
