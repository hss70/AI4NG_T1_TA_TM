# AI4NG classifier publishing at Bath

This stack builds the MI classifier from `hss70/AI4NG_T1_TA_TM` on `uni-prod`.
It is separate from `AI4NG-T1-Training-prod`. It does not deploy Lambdas,
enable the upload rule or submit Batch jobs. It creates two Bath service roles,
a log group with 30 days of retention, a Linux CodeBuild project and a queued V2
CodePipeline. The project runs a privileged Docker build in CodeBuild's managed
network. The training job still runs in the existing private research subnets.

## Before deploying

1. Confirm the approved GitHub connection belongs to the Bath account in
   `eu-west-2`, is `AVAILABLE` and can read this particular repository.
   GitHub App access must cover the repository. Check with the connection owner
   if the connection is shared. The old Neubiq ARN belongs to another account.
2. Review the source branch before publishing. The classifier pipeline reads
   `ci-cd/buildspec-container-bath.yml` from `uni-prod`. Merge that file into
   the pipeline source branch before applying the revised pipeline template.
3. Make sure the source branch is safe to publish. CodeConnections copies the
   whole tracked snapshot into the Bath artifact bucket **before** the approval
   step. Do not include study data or a Firebase service-account key. A deleted
   file in the working tree may still be tracked in the proposed commit.
   Rotate any real key that has been committed and follow the repository's
   credential remediation process. Do not print the key contents.
4. Once reviewed, publish the clean `uni-prod` branch to the intended AI4NG
   repository. Include `ci-cd/buildspec-container-bath.yml` and the classifier inputs.
   The pipeline reads the remote branch, including its buildspec.

## Check the connection and preview

Run from the repository root in PowerShell. The first block is read-only.

```powershell
$bath = @('--profile','bath','--region','eu-west-2','--no-cli-pager')
aws sts get-caller-identity @bath --query Account --output text
aws codeconnections list-connections @bath --provider-type-filter GitHub `
    --query "Connections[].{Name:ConnectionName,Status:ConnectionStatus,Arn:ConnectionArn}" `
    --output table
aws codepipeline list-pipelines @bath --query "pipelines[].name" --output table
aws codebuild list-projects @bath --query projects --output table
```

If a pipeline or project with the proposed names exists, review its source and
owner first. The following command creates an unexecuted change set for a
separate stack. It does not publish an image.

```powershell
& {
    $account = aws sts get-caller-identity @bath --query Account --output text
    if ($LASTEXITCODE -ne 0 -or $account -ne '748752133403') { throw 'Check the Bath profile' }
    $connection = Read-Host 'Paste the approved Bath GitHub connection ARN'
    if ($connection -notmatch '^arn:aws:(codeconnections|codestar-connections):eu-west-2:748752133403:connection/[A-Za-z0-9-]+$') {
        throw 'Expected a Bath connection in eu-west-2'
    }
    $result = aws codeconnections get-connection @bath --connection-arn $connection --output json
    if ($LASTEXITCODE -ne 0) { throw 'Connection lookup failed' }
    $c = ($result | ConvertFrom-Json).Connection
    if ($c.ProviderType -ne 'GitHub' -or $c.ConnectionStatus -ne 'AVAILABLE') { throw 'Check GitHub connection' }
    aws cloudformation deploy @bath `
        --template-file ci-cd/classifier-bath.yaml `
        --stack-name AI4NG-T1Docker-prod `
        --parameter-overrides "ConnectionArn=$connection" DetectChanges=false `
        --capabilities CAPABILITY_NAMED_IAM `
        --tags Project=AI4NG Environment=prod `
        --no-execute-changeset
}
```

Inspect the exact change set returned by the CLI. A fresh deployment should
show five additions. Execution can start the source stage immediately. Check
the commit shown in the Review stage before approving. The action builds the
Linux amd64 image and publishes the first 12 characters of the Git commit
as a candidate tag. It leaves the live job definition and latest tag alone.
Record the digest printed by the build. For a new stack, set
`T1_CLASSIFIER_DIGEST` to that reviewed sha256 digest before running the
preview tool. For an existing stack, review the separate image change with
the previous digest recorded for rollback. See [release screening](RELEASE.md).
An approval can incur CodeBuild, CodePipeline, logging and storage charges.

## After publication

```powershell
$commitTag = (Read-Host 'First 12 characters of the reviewed commit')
aws ecr describe-images @bath --repository-name ai4ng-prod-eeg-classifier `
    --image-ids "imageTag=$commitTag" `
    --query "imageDetails[0].{Digest:imageDigest,Tags:imageTags,Published:imagePushedAt}" --output json
```

By default new commits do not automatically start a run. Use Release change
in CodePipeline for a reviewed revision. To start a queued run for each
new branch commit, update the stack parameter `DetectChanges` to `true`.
Review is still required before building. Restrict direct CodeBuild start and
buildspec override permissions to trusted operators. The build can publish to
the classifier repository. No existing GitHub AWS access keys are needed.
