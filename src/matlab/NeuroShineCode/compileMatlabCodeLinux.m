% compileMatlabCodeLinux  Build the Linux FBCSP_Training binary for the Neubiq container.
%
% Run on Linux from the Code folder:   matlab -batch "compileMatlabCodeLinux"
%
% outDir defaults to the Neubiq repo's ContainerCode output folder when the two
% repos sit side by side; set NEUBIQ_CONTAINER_OUTPUT to override.

codeDir = fileparts(mfilename('fullpath'));
outDir = getenv('NEUBIQ_CONTAINER_OUTPUT');
if isempty(outDir)
    outDir = fullfile(codeDir, 'output');
end
if ~isfolder(outDir)
    mkdir(outDir);
else
    delete(fullfile(outDir, '*'));
end

oldDir = cd(codeDir);
cleanup = onCleanup(@() cd(oldDir));

tbDir = fullfile(codeDir, 'Toolbox (used elements)');
fprintf('Compiling FBCSP_Training for Linux into %s\n', outDir);
mcc('-m', 'FBCSP_Training.m', ...
    '-I', fullfile(codeDir, 'Cloud'), ...
    '-I', tbDir, ...
    '-I', fullfile(tbDir, 'from eeglab14_1_1b'), ...
    '-a', fullfile(codeDir, 'Standard-10-20-Cap81.locs'), ...
    '-d', outDir);
disp('Complete');
