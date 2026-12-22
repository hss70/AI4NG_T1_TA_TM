#!/usr/bin/env bash
# Synthetic sessions only. No AWS calls or participant files.
set -euo pipefail
cd "$(dirname "$0")/.."
bash -n src/ContainerCode/download_and_run.sh
sh -n src/ContainerCode/ClassifierTraining/output/run_FBCSP_Training.sh
bash src/ContainerCode/test_parallel_config.sh
python3 ci-cd/check_workflows.py
# Install in a disposable directory to keep dependencies out of SAM packaging.
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp src/lambdas/sessionRouter/{app.js,app.test.js,package.json} "$tmp/"
npm --prefix "$tmp" install --ignore-scripts --no-package-lock --no-audit --no-fund
node --test "$tmp/app.test.js"
