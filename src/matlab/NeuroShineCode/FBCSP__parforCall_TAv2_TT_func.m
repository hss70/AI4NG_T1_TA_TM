% Parfor call in TT_func for
% Filter-bank common spatial patterns (FBCSP) framework

% Input structures

% Output structures

% REQUIRESTMENT: Matlab
% Copyright(c)2026 Attila Korik, https://researchportal.bath.ac.uk/en/persons/attila-korik


%% Code

   parfor par_ID = 1 : size(par_convBack,1)
  
    % wm = par_convBack{par_ID,1};    % p_id=[index1, ... indexN] : dimX indices from wm_par index 
    % autorun_subjID2 = wm(1,1);
    % autorun_sessionID2 = wm(1,2);
    % autorun_outerFoldID = wm(1,3);
    % FBCSP_TAv2_TT_coreFunc(TRANS, autorun_subjID2, autorun_sessionID2, autorun_outerFoldID, perm_ID)
    
    autorun_subjID2 = par_convBack{par_ID,1}(1,1);
    autorun_sessionID2 = par_convBack{par_ID,1}(1,2);
    autorun_outerFoldID = par_convBack{par_ID,1}(1,3);
    par_w0{par_ID,1} = FBCSP_TAv2_TT_coreFunc(TRANS, autorun_subjID2, autorun_sessionID2, autorun_outerFoldID, perm_ID);
    
    % FBCSP_TAv2_TT_coreFunc(TRANS, par_convBack{par_ID,1}(1,1), par_convBack{par_ID,1}(1,2), par_convBack{par_ID,1}(1,3), perm_ID)
   end

%% Comments


