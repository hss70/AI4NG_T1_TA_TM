# Running NeuroShine FBCSP in the Neubiq cloud

The desktop flow (`FBCSP__START_GUI` / `FBCSP__START_manual`) is unchanged.
Cloud mode is switched on only when `FBCSP_Training.m` runs (it sets `FBCSP_CLOUD=1`).

## Files added for the cloud

| File | Purpose |
| --- | --- |
| `FBCSP_Training.m` | Entry point compiled into the container binary: CSV -> .mat, `FBCSP__TM`, then results -> `OUTPUT_DIR` |
| `FBCSP_isCloud.m` | `true` when `FBCSP_CLOUD=1` |
| `FBCSP_montage_config.m` | Montage table (`MI`, `MIVEP`, `MIF`, `MIF8b`, `VEP`), chosen by `Montage` in metadata.json |
| `batchConvertCsvToMat.m`, `reorganiseFiles.m` | From Neubiq, unchanged |
| `ensureParpool.m`, `bandpass_singleBand.m` | From Neubiq (bandpass replaces `sim_bandpass_singleBand.slx` in cloud mode) |
| `Cloud/` | Biosig/EEGLAB helpers the compiled build needs (from Neubiq `Code/`); only on the path in cloud mode |
| `compileMatlabCodeLinux.m` | Linux `mcc` build |

## Cloud-mode changes in existing files

- `FBCSP__cf`: home folder from `HOME_DIR`; Neubiq folder layout; `save__T1_results = 1` (classifier lambda needs `T1 [results]`).
- `FBCSP__TM`: Linux-safe paths; copies each recording's `EEG_config.mat` to `Work/tmp_EEG_config.mat`.
- `FBCSP__cf_TT_A1_prep`: sample rate, montage and trial timing from metadata.json; no CAR.
- `FBCSP__cf_TT_A2_FBCSP`: parpool size from `PARALLEL_ENABLED` / `PARALLEL_WORKERS`; CSP filter pairs 1/2/3 by channel count; drops MI-feature tasks that need more features than exist; heavy plots off.
- `FBCSP_A10_offlineClass_prep`: `bandpass_singleBand.m` instead of Simulink.
- `FBCSP_TAv2_TrainTest`, `FBCSP_TAv2_TT_func`: `ensureParpool` (also used on desktop; same behaviour).

## metadata.json

```json
{ "EEGChannels": 8, "Frequency": 125.0, "Montage": "MIVEP", ... }
```

`TrialTiming` is optional: `"Neubiq"` (default: -3000..+7000 ms, task window 400..7000 ms) or `"NeuroShine"` (-3000..+4000 ms, task window 400..4000 ms, from the Normal Timing Setup in `FBCSP__cf_TT_A1_prep`).

`Montage` is optional. Without it the Neubiq rule applies (3 channels -> C3 CZ C4, 8 channels -> C3 CZ C4 P3 O1 P7 OZ PZ).

## Test on Linux (desktop MATLAB, no compile)

```bash
mkdir -p /tmp/fbcsp/Dependents /tmp/fbcsp/Work/CSV/test_user/test_session
cp Code/Standard-10-20-Cap81.locs /tmp/fbcsp/Dependents/
cp <neubiq>/TestData/TestUpload_20250618121942/{data.csv,metadata.json} /tmp/fbcsp/Work/CSV/test_user/test_session/
HOME_DIR=/tmp/fbcsp OUTPUT_DIR=/tmp/fbcsp/Results PARALLEL_WORKERS=2 \
  matlab -batch "cd Code; FBCSP_Training"
```

Compare `/tmp/fbcsp/Results` with `<neubiq>/TestData/ContainerTests/test_results`.

## Build and deploy

1. Linux: `cd src/matlab/NeuroShineCode; NEUBIQ_CONTAINER_OUTPUT="$(pwd)/../../ContainerCode/ClassifierTraining/output" matlab -batch compileMatlabCodeLinux`
2. Rebuild and push the image as in `<neubiq>/src/ContainerCode/readme.md`.
