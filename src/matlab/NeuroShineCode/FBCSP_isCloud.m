function tf = FBCSP_isCloud()
% FBCSP_ISCLOUD True when running in the Neubiq cloud pipeline.
%   Cloud mode is switched on by FBCSP_Training.m (setenv FBCSP_CLOUD=1).
%   It can also be set by hand (setenv('FBCSP_CLOUD','1')) to test the
%   cloud flow in desktop MATLAB. The GUI/manual desktop flow leaves it off.
    tf = strcmp(getenv('FBCSP_CLOUD'), '1');
end
