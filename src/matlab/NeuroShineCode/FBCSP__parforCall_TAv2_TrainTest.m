% Parfor call TrainTest for
% Filter-bank common spatial patterns (FBCSP) framework

% Input structures

% Output structures

% REQUIRESTMENT: Matlab
% Copyright(c)2026 Attila Korik, https://researchportal.bath.ac.uk/en/persons/attila-korik


%% Code

     if VA_TRANS.T1_tryCounter == 1
      parfor par_ID = 0 : VA_TRANS.c.eval.permut_number
        
       try
        % % parTMP_eval{par_ID+1} = FBCSP_TAv2_TT_offline_TM_func(VA_TRANS, par_ID, 1);
        if w.parCore.parforUsed == 1
          parTMP_eval{par_ID+1} = FBCSP_TAv2_TT_offline_TM_func(VA_TRANS, par_ID, 0);
        elseif w.parCore.parforUsed == 2
          parTMP_eval{par_ID+1} = FBCSP_TAv2_TT_offline_TM_func(VA_TRANS, par_ID, 1);
        end
       catch
        % fprintf(['TM(',num2str(perm_ID),') trainTest: ',num2str(wm_taskID),'/',num2str(size(TM.taskParam,1)),'\n'])
        fprintf(['TM(',num2str(par_ID),'): catched\n'])
        parTMP_eval{par_ID+1} = '';
       end
        
      end
     else
      parfor par_ID = 0 : VA_TRANS.c.eval.permut_number
        
        % % parTMP_eval{par_ID+1} = FBCSP_TAv2_TT_offline_TM_func(VA_TRANS, par_ID, 1);
        if w.parCore.parforUsed == 1
          parTMP_eval{par_ID+1} = FBCSP_TAv2_TT_offline_TM_func(VA_TRANS, par_ID, 0);
        elseif w.parCore.parforUsed == 2
          parTMP_eval{par_ID+1} = FBCSP_TAv2_TT_offline_TM_func(VA_TRANS, par_ID, 1);
        end
        parTMP_eval{par_ID+1} = FBCSP_TAv2_TT_offline_TM_func(VA_TRANS, par_ID, w.parCore.parforUsed-1);
        
      end
     end

%% Comments


