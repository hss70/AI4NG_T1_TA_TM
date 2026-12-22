% FBCSP_Training  Cloud entry point (Neubiq T1_TA_TM container).
%
% Compiled with mcc into the FBCSP_Training binary that download_and_run.sh
% runs. Expects these environment variables (set by the container):
%   HOME_DIR    e.g. /app/work
%   OUTPUT_DIR  e.g. /app/work/Results
%   PARALLEL_ENABLED, PARALLEL_WORKERS (optional)
%
% Folder layout under HOME_DIR:
%   Dependents/Standard-10-20-Cap81.locs
%   Work/CSV/<user>/<session>/{data.csv, metadata.json}
%   Work/SourceData (EEG_rec)/<user>/<session>/{EEG_rec.mat, EEG_config.mat}  (created here)
%   Work/T1/...                                                                (results)
%
% Desktop use is unchanged: run FBCSP__START_GUI or FBCSP__START_manual.

setenv('FBCSP_CLOUD', '1');

homeDir = getenv('HOME_DIR');
if isempty(homeDir)
    error('FBCSP_Training: HOME_DIR environment variable is not set.');
end
if isempty(getenv('OUTPUT_DIR'))
    error('FBCSP_Training: OUTPUT_DIR environment variable is not set.');
end

% 1) CSV + metadata.json -> EEG_rec.mat + EEG_config.mat
workDir = fullfile(homeDir, 'Work');
batchConvertCsvToMat;
clear;

% 2) Train/test with the NeuroShine task manager
FBCSP__TM;
clear;

% 3) Move Work/T1 to OUTPUT_DIR and write .json twins of every .mat
homeDir = getenv('HOME_DIR');
reorganiseFiles(fullfile(homeDir, 'Work', 'T1'), getenv('OUTPUT_DIR'));
clear;
