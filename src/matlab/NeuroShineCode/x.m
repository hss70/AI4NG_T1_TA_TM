
wm1 = [V1_TRANS.f.BaseDir, filesep, 'tmp_Z1_stored.mat'];
if isfile(wm1)
  delete(wm1)
end

%%

allClass.validCh_trials.train

%%

% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! 
% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! 
% !!!!!!!!! oscTrack Modification !!!!!!!!! 
% !!!!!!!!!!!!!!!!! START !!!!!!!!!!!!!!!!! 
% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! 
% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! 
% try
%   if isfield(VA_TRANS.c.prep, 'oscTrack')
%     VA_TRANS.c.prep.trial.trig_PRE_ms = VA_TRANS.c.prep.trial.trig_PRE_ms + VA_TRANS.c.prep.oscTrack.prep.winSize_ms;    % -CLWinSize -priorSec (-instructionLenght) 
% %     VA_TRANS.c.prep.trial.trig_PST_ms = VA_TRANS.c.prep.trial.trig_PST_ms + VA_TRANS.c.prep.oscTrack.prep.winSize_ms;    % -CLWinSize -priorSec (-instructionLenght) 
%     VA_TRANS.c.prep.trial.eval.ref_interval_ms = VA_TRANS.c.prep.trial.eval.ref_interval_ms + VA_TRANS.c.prep.oscTrack.prep.winSize_ms;     % refPeakDA_searchInterval_basedOnTrig_ms
%     VA_TRANS.c.prep.trial.eval.task_interval_ms = VA_TRANS.c.prep.trial.eval.task_interval_ms + VA_TRANS.c.prep.oscTrack.prep.winSize_ms;   % taskPeakDA_searchInterval_basedOnTrig_ms
%   end
% catch
% end
% % % % VA_TRANS.c.prep.trial.trig_PRE_ms = -3000 +1000;    % -CLWinSize -priorSec (-instructionLenght) 
% % % % VA_TRANS.c.prep.trial.trig_PST_ms = 4000 +1000;
% % % % VA_TRANS.c.prep.trial.eval.smoothDistance_ms = 100;
% % % % VA_TRANS.c.prep.trial.eval.ref_interval_ms = [-1000,0] +1000;     % refPeakDA_searchInterval_basedOnTrig_ms
% % % % VA_TRANS.c.prep.trial.eval.task_interval_ms = [400,4000] +1000;   % taskPeakDA_searchInterval_basedOnTrig_ms
% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! 
% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! 
% !!!!!!!!! oscTrack Modification !!!!!!!!! 
% !!!!!!!!!!!!!!!!!  END  !!!!!!!!!!!!!!!!! 
% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! 
% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! 


%%

% tr{wm_subjID2,wm_sessionID2}{wm_bandID,wm_targetID}(wk, wt, wa)

      wf.train.features.band{wf_wm_bandID,1} = extractCSPFeatures(wf.train.EEG, wf.trainTest.CSP.CSPMatrix{wf_wm_bandID,1}, wm_CSP_filterPairNumber);
      wf.train.features.band{wf_wm_bandID,1} = csc_noVariance__extractCSPFeatures(wf.train.EEG, wf.trainTest.CSP.CSPMatrix{wf_wm_bandID,1}, wm_CSP_filterPairNumber);
