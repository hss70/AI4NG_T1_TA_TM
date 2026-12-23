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
aws codepipeline get-pipeline-state --name AI4NG-T1Docker-dev --profile bath --region eu-west-2 --query "stageStates[].[stageName,latestExecution.status]" --output table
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

The split replaces AI4NG-T1-dev. Save any required legacy execution records
before migrating. Check that no release or rollback is in progress. For a
failed rollback, review the denied resources, continue rollback with an
authorised Bath session and wait for UPDATE_ROLLBACK_COMPLETE. Never skip
resources as part of setup. A build on the old CI definition stops before
deploying because it lacks the processing-dev-v3 marker.

* AI4NG-T1Docker-dev watches src/ContainerCode and the Docker buildspec. It
  builds, smoke-tests and pushes a candidate to dev ECR. No stack update runs.
  In AI4NG-Deployment on uni-dev, use Release-BathT1Image.ps1 to preview
  the digest and explicitly release the reviewed execution under Bath SSO.
  Rerun setup after the first pin to create the processing pipeline.
* AI4NG-T1ProcessingUnit-dev watches Lambda, infra and screening paths.
  It packages SAM, preserves live parameters including the pinned digest,
  and reviews the change set before executing. Batch resources and their
  job and task roles require separate infrastructure review. Revert a routine
  processing change on uni-dev and verify DeployDev to roll back.
* CI template changes require setup again. DetectChanges=false removes
  both push triggers. Inspect queued releases separately. Initial setup uses
  parallel-8. Verify available Fargate capacity before synthetic tests.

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

### Bath Step Functions boundary

Use buildspec-processing-dev.yml for split processing. The older buildspec-dev.yml is retained for the previous CI stack during migration. The stable packages/processing prefix lets SAM reuse unchanged workflow artifacts. If a screened plan touches a state machine or its execution role, UpdateDev exports T1_RESULT=REVIEW and T1_PLAN without executing. Review and execute the exact plan using the Bath SSO instructions from AI4NG-Deployment on uni-dev. Only DEPLOYED and UNCHANGED indicate automatic completion. Batch changes remain separate.
