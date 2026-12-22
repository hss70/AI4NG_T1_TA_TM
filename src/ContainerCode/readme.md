# EEG Classifier Container

This folder contains the **MATLAB-based classifier pipeline** and the **Dockerfile** to run it in a containerized environment (AWS Fargate).

---

## 🟩 Prerequisites

### 🐧 Linux MATLAB Environment (Essential for Compilation)
- **You MUST compile the MATLAB code on a Linux system** to ensure compatibility with the Docker container
- Options:
  1. **MATLAB Online**: Use MATLAB Online (requires license)
  2. **Linux VM**: Create an Ubuntu VM (recommended)
  3. **Docker**: Use MATLAB's Docker image (advanced)
- MATLAB Compiler Runtime (MCR) will be installed automatically in the Docker image

### 📦 Required Software
| Software | Purpose | Installation |
|----------|---------|--------------|
| **MATLAB R2024b+** | Code compilation | [Linux Download](https://www.mathworks.com/support/install/matlab.html) |
| **Docker** | Containerization | `sudo apt install docker.io` |
| **AWS CLI** | AWS interaction | `curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip" && unzip awscliv2.zip && sudo ./aws/install` |

---

## 🟩 MATLAB Compilation (Linux Required)

### ⚠️ Critical: Must be done on Linux

**Option 1: Use the provided script (Recommended)**
```bash
# Navigate to ContainerCode directory
cd src/ContainerCode

# Run the compilation script
./compile_matlab.sh
```

**Option 2: Manual compilation**
```bash
# 1. Navigate to MATLAB source directory
cd src/matlab

# 2. Launch MATLAB (GUI or command line)
matlab
```

**In MATLAB:**
```matlab
% 3. Run the compilation script
compileMatlabCodeLinux
```

**Expected Output in `output/` directory:**
- `FBCSP_Training` - Compiled binary
- `FBCSP_Training.ctf` - Component Technology File  
- `run_FBCSP_Training.sh` - Bootstrap script

**Verify Linux Compatibility:**
```bash
file ClassifierTraining/Code/output/FBCSP_Training
# Should show: ELF 64-bit LSB executable, x86-64
```

---

## 🟩 Docker Build & Deployment

### Local Docker Build
```bash
# Navigate to ContainerCode directory
cd src/ContainerCode

# Build the Docker image
docker build -t eeg-classifier:latest .
```

### Test Locally (Optional)
```bash
docker run --rm \
  -e AWS_ACCESS_KEY_ID=your_key \
  -e AWS_SECRET_ACCESS_KEY=your_secret \
  -e AWS_DEFAULT_REGION=eu-west-2 \
  -e USER_ID=test_user \
  -e SESSION_ID=test_session \
  -e INPUT_FILE=test_data.zip \
  -e UPLOAD_BUCKET=your-upload-bucket \
  -e RESULTS_BUCKET=your-results-bucket \
  eeg-classifier:latest
```

Alternatively, you can use
```bash 
./test_with_localstack.sh
```
This will build the matlab code and the tests locally in a container

### Deploy to AWS ECR
```bash
# Get ECR login token
aws ecr get-login-password --region eu-west-2 | docker login --username AWS --password-stdin <account-id>.dkr.ecr.eu-west-2.amazonaws.com

# Tag for ECR
docker tag eeg-classifier:latest <account-id>.dkr.ecr.eu-west-2.amazonaws.com/eeg-classifier:latest

# Push to ECR
docker push <account-id>.dkr.ecr.eu-west-2.amazonaws.com/eeg-classifier:latest
```

**Note:** Deployment is managed through the environment's AWS CodePipeline. Verify the pipeline source branch and image digest before updating the processing state machine. The consolidation branch has no legacy GitHub Actions deployment workflows.

---

## 🟩 Complete Workflow

1. **Make MATLAB changes** in `ClassifierTraining/Code/`
2. **Compile on Linux** using `./compile_matlab.sh`
3. **Test Docker build** locally
4. **Commit and push** to a review branch, then deploy via the approved CodePipeline

---

## 🟩 Troubleshooting

**MATLAB Compilation Issues:**
- Ensure you're on a Linux system
- Check MATLAB Compiler license
- Verify all dependencies are in the path

**Docker Build Issues:**
- Ensure compiled binaries exist in `ClassifierTraining/Code/output/`
- Check that binaries are Linux-compatible (ELF format)

**Runtime Issues:**
- Check environment variables are set correctly
- Verify S3 bucket permissions
- Check CloudWatch logs for detailed error messages

## MI execution profiles

The MI-only Fargate task overrides are controlled by the CloudFormation
parameter `MiExecutionProfile` in `infra/trainingPipelineTemplate.yaml`.

| Profile | CPU units | Memory (MiB) | PARALLEL_ENABLED | PARALLEL_WORKERS |
| --- | ---: | ---: | ---: | ---: |
| serial (default) | 1024 | 4096 | 0 | 1 |
| parallel-2 | 2048 | 8192 | 1 | 2 |
| parallel-8 | 16384 | 57344 | 1 | 8 |

The deployment environment can select a profile using its CloudFormation
parameter overrides. Session metadata cannot override parallel settings.
The defaults for direct container invocations are serial (0, 1); to test
parallel training set `PARALLEL_ENABLED=1` and `PARALLEL_WORKERS=2`.
Only core MATLAB training is parallelised; the permutation loop remains
disabled.

The executable at `ClassifierTraining/output/FBCSP_Training` is restored
from the historical `newParallelTest` commit
`c944f48e4dad7a245fb8b9665798711220b1dc44` (blob
`63c46db3ca32434e270876c3f3a37596b62a2f82`), also used by the MVEP branch
of T1. It was not recompiled during consolidation. Build and validate the
image before activating a parallel profile. Compare serial and parallel
training outputs on identical MI input (including classifier parameters
and metrics) and measure duration and actual pool size in Fargate logs.

The following test runs the entrypoint using local mocks, without AWS,
MATLAB or Docker:

```bash
bash src/ContainerCode/test_parallel_config.sh
```

Historical local benchmarking (three runs per configuration) is retained
on `newParallelTest`. Two workers averaged approximately 508 seconds
versus 843 seconds serial; the 8-worker Fargate configuration still
requires its own benchmark. Do not treat local timings as AWS measurements.
