% Config file for
% Filter-bank common spatial patterns (FBCSP) framework

% Input structures

% Output structures

% REQUIRESTMENT: Matlab
% Copyright(c)2026 Attila Korik, https://researchportal.bath.ac.uk/en/persons/attila-korik


%% V1 Setup

% V1_TRANS.f.HomeDir = '<local-path>';
if FBCSP_isCloud()
  V1_TRANS.f.HomeDir = getenv('HOME_DIR');    % Cloud: set by the container (e.g. /app/work)
else
  tmp_dir = pwd; cd ..; V1_TRANS.f.HomeDir = pwd; cd(tmp_dir); clearvars tmp_dir
end

% % % % V1_TRANS.f.SourceDataDir =  [V1_TRANS.f.HomeDir,'\Work\SourceData (EEG_rec)'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
V1_TRANS.f.SourceDataDir = [V1_TRANS.f.HomeDir, filesep, 'Work', filesep, 'SourceData'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% 
% V1_TRANS.f.SourceDataName = 'tr.mat';   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % options: 'EEG_rec.mat' or tr.mat' 
V1_TRANS.f.SourceDataName = 'EEG_rec.mat';   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % options: 'EEG_rec.mat' or tr.mat' 

% % % % V1_TRANS.f.PreviousResultDir =  [V1_TRANS.f.HomeDir,'\Work\T1\Results'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % ='': all data processed and if was processed any with the same subfolder the old result will be overwritten for that --- OTHERWISE: by set an old result T1/Result dir: only those data files that have not been processed previously will be executed 
% % % % V1_TRANS.f.PreviousResultDir = [V1_TRANS.f.HomeDir,'\Results\Perm3, B3-6, cf1s (parts)\part 02 stop with ERROR (+ q&a)\T1\Results'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % ='': all data processed and if was processed any with the same subfolder the old result will be overwritten for that --- OTHERWISE: by set an old result T1/Result dir: only those data files that have not been processed previously will be executed 
% V1_TRANS.f.PreviousResultDir =  '';   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % ='': all data processed and if was processed any with the same subfolder the old result will be overwritten for that --- OTHERWISE: by set an old result T1/Result dir: only those data files that have not been processed previously will be executed 
V1_TRANS.f.PreviousResultDir =  [V1_TRANS.f.HomeDir, filesep,'Work', filesep, 'T1', filesep, 'Results'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % ='': all data processed and if was processed any with the same subfolder the old result will be overwritten for that --- OTHERWISE: by set an old result T1/Result dir: only those data files that have not been processed previously will be executed 

% % % % V1_TRANS.f.BaseDir = [V1_TRANS.f.HomeDir,'\Work'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % =1: task VS relax classification pair used      
V1_TRANS.f.BaseDir = [V1_TRANS.f.HomeDir, filesep, 'Work'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % =1: task VS relax classification pair used      
% % % % V1_TRANS.f.BaseDir_for_trainTest = [V1_TRANS.f.HomeDir,'\Work'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % =1: task VS relax classification pair used      
V1_TRANS.f.DataSubDir = 'TMP Data';
V1_TRANS.f.TrainTestSubDir = 'TrainTest';
% % % % V1_TRANS.f.Subj1Sess1SubDir = 'Subj 01\Session 01';
V1_TRANS.f.Subj1Sess1SubDir = ['Subj 01', filesep, 'Session 01'];
% % % % VA_TRANS.f.classSubDir{1} = '01 LR';
% % % % VA_TRANS.f.classSubDir{2} = '02 FR';
% % % % VA_TRANS.f.classSubDir{3} = '03 LF';
V1_TRANS.f.classSubDir{1} = 'EEG';

V1_TRANS.f.T1_subDir = 'T1';
% V1_TRANS.f.T1_online_subSubDir = '';          % if='': not used (including auto-selected conf & w0_matrix ...)
V1_TRANS.f.T1_online_subSubDir = 'Online';          % if='': not used (including auto-selected conf & w0_matrix ...)
% V1_TRANS.f.T1_param_subSubDir = '';          % if='': not used (including auto-selected conf & w0_matrix ...)
V1_TRANS.f.T1_param_subSubDir = 'Param';          % if='': not used (including auto-selected conf & w0_matrix ...)
V1_TRANS.f.T1_prdata_subSubDir = '';          % if='': not used (including auto-selected conf & w0_matrix ...)
% V1_TRANS.f.T1_prdata_subSubDir = 'PrData';          % if='': not used (including auto-selected conf & w0_matrix ...)
% V1_TRANS.f.T1_result_subSubDir = '';  % if='': not used (including results of the auto-selected FBCSP)
V1_TRANS.f.T1_results_subSubDir = 'Results';  % if='': not used (including results of the auto-selected FBCSP)
V1_TRANS.f.save__T1_results = 0;  % =1: save 'T1 [result_table].mat', =0: NOT save 'T1 [result_table].mat'

% % % % V1_TRANS.f.T1_results_fileName = 'T1 [results].mat';
% % % % V1_TRANS.f.T1_result_table_fileName = 'T1 [result_table].mat';

% % % % V1_TRANS.f.chanlocs_dir = [V1_TRANS.f.HomeDir,'\Code'];
V1_TRANS.f.chanlocs_dir = [V1_TRANS.f.HomeDir, filesep, 'Code'];
% V1_TRANS.f.chanlocs_dir = '<local-path>';
V1_TRANS.f.chanlocs_filename = 'Standard-10-20-Cap81.locs';

V1_TRANS.processed_taskIDs = '';

V1_TRANS.SW.T1_maxTrainTestTry = 0; 

% V1_TRANS.SW.ssr_code__ss2_sbSs12 = 2;  % !!!! =2:for original Frame_CL version, =12:for Core Edition !!!! 
V1_TRANS.SW.ssr_code__ss2_sbSs12 = 12;  % !!!! =2:for original Frame_CL version, =12:for Core Edition !!!! 


%% Rewriting values with stored by frame in 'tmp_Z1_stored.mat'

% % % %     tmp_dir = pwd;
% % % %     try
% % % %         % cd ..; cd ..; cd ..; load('tmp_Z1_stored.mat');
% % % %         % load([V1_TRANS.f.HomeDir, filesep, 'Work', filesep, 'tmp_Z1_stored.mat']);   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % % %         tmp_imp = load([VA_TRANS.f.workDir, filesep, 'tmp_Z1_stored.mat']);   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % % %         % F1_TRANS = tmp_imp.TM_store.F1_TRANS;
% % % %         z1_wm1 = tmp_imp.TM_store.z1_wm1;
% % % %         z1_wm2 = tmp_imp.TM_store.z1_wm2;
% % % %         % z1_wm3 = tmp_imp.TM_store.z1_wm3;
% % % % 
% % % %         % VA_TRANS.c.prep.EEG.rec.sr = tmp_imp.TM_store.F1_TRANS.TT.c.EEG_rec_sr__for__FBCSP__cf_TT_A1_prep;
% % % %         xxx_EEG_rec_sr = tmp_imp.TM_store.F1_TRANS.TT.c.EEG_rec_sr__for__FBCSP__cf_TT_A1_prep;
% % % % 
% % % %         % F1_TRANS.w_TT.c.T1_sets.band = {{1:4}, {2:5}, {3:6}};
% % % %         % F1_TRANS.w_TT.c.T1_sets.ch = {{'FP1';'FP2';'F3';'FZ';'F4';'T7';'C3';'CZ';'C4';'T8';'P3';'PZ';'P4';'PO7';'PO8';'OZ'}, {'F3';'FZ';'F4';'C3';'CZ';'C4';'P3';'PZ';'P4'}};
% % % %         % F1_TRANS.w_TT.c.T1_sets.cfWin = {1, 2};
% % % %         
% % % %         % VA_TRANS.c.classSetup.band.usedIDs = tmp_imp.TM_store.F1_TRANS.w_TT.c.T1_sets.band{1, z1_wm1}{1,1};
% % % %         xxx_band_usedIDs = tmp_imp.TM_store.F1_TRANS.w_TT.c.T1_sets.band{1, z1_wm1}{1,1};
% % % %         % VA_TRANS.c.prep.EEG.used.ch.name = tmp_imp.TM_store.F1_TRANS.w_TT.c.T1_sets.ch{1, z1_wm2};
% % % %         xxx_EEG_used_ch_name = tmp_imp.TM_store.F1_TRANS.w_TT.c.T1_sets.ch{1, z1_wm2};
% % % %     catch
% % % %     end
% % % %     cd(tmp_dir)
% % % %     clearvars tmp_dir tmp_imp z1_wm1 z1_wm2
    tmp_dir = pwd;
    try
        % cd ..; cd ..; cd ..; load('tmp_Z1_stored.mat');
        % load([V1_TRANS.f.HomeDir, filesep, 'Work', filesep, 'tmp_Z1_stored.mat']);   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
        tmp_imp = load([V1_TRANS.f.HomeDir, filesep, 'Work', filesep, 'tmp_Z1_stored.mat']);   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! ]
        F1_TRANS = tmp_imp.TM_store.F1_TRANS;
        
        V1_TRANS.f.SourceDataName = F1_TRANS.f.SourceDataName;
        % 
        if F1_TRANS.XXX.SW.ignoreProcessdData1_useAllData0__for.f.PreviousResultDir == 1
          % % % % V1_TRANS.f.PreviousResultDir =  [V1_TRANS.f.HomeDir,'\Work\T1\Results'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % ='': all data processed and if was processed any with the same subfolder the old result will be overwritten for that --- OTHERWISE: by set an old result T1/Result dir: only those data files that have not been processed previously will be executed 
          V1_TRANS.f.PreviousResultDir =  [V1_TRANS.f.HomeDir, filesep, 'Work', filesep, 'T1', filesep, 'Results'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % ='': all data processed and if was processed any with the same subfolder the old result will be overwritten for that --- OTHERWISE: by set an old result T1/Result dir: only those data files that have not been processed previously will be executed 
        elseif F1_TRANS.XXX.SW.ignoreProcessdData1_useAllData0__for.f.PreviousResultDir == 0
          V1_TRANS.f.PreviousResultDir =  '';   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % ='': all data processed and if was processed any with the same subfolder the old result will be overwritten for that --- OTHERWISE: by set an old result T1/Result dir: only those data files that have not been processed previously will be executed 
        end
        % 
        % % V1_TRANS.f.T1_online_subSubDir = F1_TRANS.f.T1_online_subSubDir;
        % % V1_TRANS.f.T1_param_subSubDir = F1_TRANS.f.T1_param_subSubDir;
        % % V1_TRANS.f.T1_prdata_subSubDir = F1_TRANS.f.T1_prdata_subSubDir;
        % % V1_TRANS.f.T1_results_subSubDir = F1_TRANS.f.T1_results_subSubDir;
        if F1_TRANS.XXX.SW.T1_online__stored == 0
          V1_TRANS.f.T1_online_subSubDir = '';          % if='': not used (including auto-selected conf & w0_matrix ...)
        elseif F1_TRANS.XXX.SW.T1_online__stored == 1
          V1_TRANS.f.T1_online_subSubDir = 'Online';          % if='': not used (including auto-selected conf & w0_matrix ...)
        end
        if F1_TRANS.XXX.SW.T1_param__stored == 0
          V1_TRANS.f.T1_param_subSubDir = '';          % if='': not used (including auto-selected conf & w0_matrix ...)
        elseif F1_TRANS.XXX.SW.T1_param__stored == 1
          V1_TRANS.f.T1_param_subSubDir = 'Param';          % if='': not used (including auto-selected conf & w0_matrix ...)
        end
        if F1_TRANS.XXX.SW.T1_prdata__stored == 0
          V1_TRANS.f.T1_prdata_subSubDir = '';          % if='': not used (including auto-selected conf & w0_matrix ...)
        elseif F1_TRANS.XXX.SW.T1_prdata__stored == 1
          V1_TRANS.f.T1_prdata_subSubDir = 'PrData';          % if='': not used (including auto-selected conf & w0_matrix ...)
        end
        if F1_TRANS.XXX.SW.T1_results__stored == 0
          V1_TRANS.f.T1_results_subSubDir = '';          % if='': not used (including auto-selected conf & w0_matrix ...)
        elseif F1_TRANS.XXX.SW.T1_results__stored == 1
          V1_TRANS.f.T1_results_subSubDir = 'Results';          % if='': not used (including auto-selected conf & w0_matrix ...)
        end
        % 
        V1_TRANS.f.chanlocs_filename = F1_TRANS.f.chanlocs_filename;
    catch
    end
    cd(tmp_dir)
    clearvars tmp_dir tmp_imp F1_TRANS


%% Cloud overrides (Neubiq container; see FBCSP_Training.m)

if FBCSP_isCloud()
  % Folder layout written by batchConvertCsvToMat / download_and_run.sh
  V1_TRANS.f.SourceDataDir = fullfile(V1_TRANS.f.HomeDir, 'Work', 'SourceData (EEG_rec)');
  V1_TRANS.f.SourceDataName = 'EEG_rec.mat';
  V1_TRANS.f.PreviousResultDir = '';    % each container run is a fresh session: process everything
  V1_TRANS.f.BaseDir = fullfile(V1_TRANS.f.HomeDir, 'Work');
  V1_TRANS.f.chanlocs_dir = fullfile(V1_TRANS.f.HomeDir, 'Dependents');
  V1_TRANS.f.chanlocs_filename = 'Standard-10-20-Cap81.locs';
  % Outputs the Neubiq lambdas read
  V1_TRANS.f.T1_online_subSubDir = 'Online';
  V1_TRANS.f.T1_param_subSubDir = 'Param';
  V1_TRANS.f.T1_prdata_subSubDir = '';
  V1_TRANS.f.T1_results_subSubDir = 'Results';
  V1_TRANS.f.save__T1_results = 1;    % 'T1 [results].mat' -> classifierProcessor reads taskPeakDA_mean/std
  V1_TRANS.processed_taskIDs = '';
  V1_TRANS.SW.T1_maxTrainTestTry = 0;
  V1_TRANS.SW.ssr_code__ss2_sbSs12 = 2;    % ssr_code = session name only (matches Neubiq resultTable)
end




%% Comments






