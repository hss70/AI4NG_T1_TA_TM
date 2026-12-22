# T1 training on AWS Batch

The MI workflow submits a job to the private Fargate queue and waits for completion before checking the manifest. The MVEP route continues to invoke the training Lambda. The upload rule defaults to disabled.

| MiExecutionProfile | vCPU | Memory (MiB) | MATLAB parallel pool |
| --- | ---: | ---: | --- |
| serial | 1 | 4096 | Off |
| parallel-2 | 2 | 8192 | 2 workers |
| parallel-8 | 16 | 57344 | 8 workers |

The template defaults to serial. The dev parameter file selects parallel-8. The Batch job definition supplies the environment settings and the compute environment caps total vCPUs at the selected profile size. Jobs share this capacity.

## Benchmark inputs

Use the stack's results bucket and a fresh benchmark ID for each run. Each config uses CPU units (1024 per vCPU), memory in MiB and a unique label/run number pair. The workflow converts CPU units to Batch vCPUs. A config exceeding the deployed capacity fails validation. Omit ephemeralStorageGiB or set it to 20 to match the shared job definition.

Example input for a stack with at least two vCPUs

```json
{
  "benchmarkId": "trial-001",
  "resultsBucket": "replace-with-stack-results-bucket",
  "userId": "test-user",
  "sessionName": "test-session",
  "sessionId": "123",
  "inputFile": "test-user/test-session/test-session.zip",
  "maxConcurrency": 1,
  "configs": [
    {"label": "serial", "runNumber": 1, "cpu": "1024", "memory": "4096", "parallelEnabled": "0", "parallelWorkers": "1"},
    {"label": "two", "runNumber": 1, "cpu": "2048", "memory": "8192", "parallelEnabled": "1", "parallelWorkers": "2"}
  ]
}
```

## Deployment

The Bath pipeline templates still watch uni-prod. Before applying the updated classifier pipeline template, ensure its source branch contains ci-cd/buildspec-container-bath.yml. The root buildspec-container.yml remains the general build. The Bath preview script permits routine code updates only. Review the initial infrastructure changes, including benchmark resources, separately.
