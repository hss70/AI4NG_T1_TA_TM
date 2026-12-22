# T1 release screening

Use `uni-dev` for integration. Open a pull request from `uni-dev` into
`uni-prod` and review the exact diff, including build scripts and binary
changes. Keep fixes on the dev branch until the candidate passes.

## Before merging

1. Run `bash ci-cd/screen.sh` on Linux with Node 22, Python 3, jq, zip and
   unzip. The suite uses mock AWS and MATLAB commands and synthetic ZIPs.
   Lint the SAM and both pipeline templates with cfn-lint in eu-west-2.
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
