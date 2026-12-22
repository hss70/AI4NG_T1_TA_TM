% INFO:
% 
% A code for converting Matlab to p-locked code is copied to the "V Matlan pCode" directory within the zip
% Code which involves "parfor" cannot be converted to p-locked version as that leads to error
% 
% For the GUI version all files can be p-locked apart from "FBCSP_TAv2_TrainTest.m"
% For manual (original-style) version the three config files () also should not be p-locked (as for that case of configuration those files should be enabled to a manual editing)

% Input structures

% Output structures

% REQUIRESTMENT: Matlab
% Copyright(c)2026 Attila Korik, https://researchportal.bath.ac.uk/en/persons/attila-korik


%% Code

% Copy to a fold this code and ".m" matlab codes want to be transfererd to pCode and run this code 
% All thos matlab codes will be transferred into pCode format

% Those codes which involves "parfor" command cannot be transferred into pCode 
% Therefore, from the FBCSP framework "TAv2_TrainTest.m" cannot be transferred but all other codes can 

dir0 = pwd;
dir0_struct = dir(dir0);
for wm1 = 1 : size(dir0_struct,1)
  wm2 = dir0_struct(wm1,1).name;
  wm3 = strfind(wm2,'.m');
  if ~isempty(wm3)
    wm4 = wm2(1,1:wm3(1,end)-1);
    try
      pcode(wm4)
    catch
    end
  end
end

%% Comments



