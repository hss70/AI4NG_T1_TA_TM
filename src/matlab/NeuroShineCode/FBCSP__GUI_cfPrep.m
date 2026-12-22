% Config file for
% Graphical User Interface (GUI) of the filter-bank common spatial patterns (FBCSP) framework

% Input structures

% Output structures

% REQUIRESTMENT: Matlab
% Copyright(c)2026 Attila Korik, https://researchportal.bath.ac.uk/en/persons/attila-korik


%% Start

clear; clc;

%% Dir Config

tmp_dir = pwd; cd ..; F1_TRANS.root.c.f.dir.base = pwd; cd(tmp_dir); clearvars tmp_dir
% F1_TRANS.c.f.dir.base = pwd;

F1_TRANS.root.c.f.dir.code = [F1_TRANS.root.c.f.dir.base, filesep, 'Code'];
F1_TRANS.root.c.f.dir.work = [F1_TRANS.root.c.f.dir.base, filesep, 'Work'];
tmp_F1_TRANS = F1_TRANS;


%% Factory Default (Base) Config

% Setup Parameters 1 (Datafile and Stored Outputs)
F1_TRANS.f.SourceDataName = 'EEG_rec.mat';   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % options: 'EEG_rec.mat' or tr.mat' 
F1_TRANS.XXX.SW.ignoreProcessdData1_useAllData0__for.f.PreviousResultDir = 1;  % !!! THIS WILL BE USED FOR configure "V1_TRANS.f.PreviousResultDir" as follows: 0 -> =''; BUT 1 -> = [V1_TRANS.f.HomeDir,'\Work\T1\Results'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % ='': all data processed and if was processed any with the same subfolder the old result will be overwritten for that --- OTHERWISE: by set an old result T1/Result dir: only those data files that have not been processed previously will be executed 
% % F1_TRANS.f.T1_online_subSubDir = 'Online';          % if='': not used (including auto-selected conf & w0_matrix ...)
% % F1_TRANS.f.T1_param_subSubDir = 'Param';          % if='': not used (including auto-selected conf & w0_matrix ...)
% % F1_TRANS.f.T1_prdata_subSubDir = '';          % if='': not used (including auto-selected conf & w0_matrix ...)
% % F1_TRANS.f.T1_results_subSubDir = 'Results';  % if='': not used (including results of the auto-selected FBCSP)
F1_TRANS.XXX.SW.T1_online__stored = 1;  % !!! THIS WILL BE USED FOR configure "F1_TRANS.f.T1_online_subSubDir" as follows: 0 -> =''; BUT 1 -> ='Online'; 
F1_TRANS.XXX.SW.T1_param__stored = 1;  % !!! THIS WILL BE USED FOR configure "F1_TRANS.f.T1_param_subSubDir" as follows: 0 -> =''; BUT 1 -> ='Param'; 
F1_TRANS.XXX.SW.T1_prdata__stored = 0;  % !!! THIS WILL BE USED FOR configure "F1_TRANS.f.T1_prdata_subSubDir" as follows: 0 -> =''; BUT 1 -> ='PrData'; 
F1_TRANS.XXX.SW.T1_results__stored = 1;  % !!! THIS WILL BE USED FOR configure "F1_TRANS.f.T1_results_subSubDir" as follows: 0 -> =''; BUT 1 -> ='Results'; 

% Setup Parameters 2 (System and Environment)
F1_TRANS.SW_close_figures = 1;     % =1: close result figures after plotted and saved, =0: keep open the figures
F1_TRANS.set.w.switch.tr.allValid = 1;
F1_TRANS.c.SW.DA_calc_basic1_balanced2 = 2;     % =1: basic (unbalanced) DA calculated using 100*(ok/all) option, =2: balanced DA calculated 100*((ok_class1/all_class1)/2 + (ok_class1/all_class1)/2)
F1_TRANS.c.SW.store_classLabels_used = 0;     % =0: not used, =1: store target and decoded classes for trials were used in trainTest 
F1_TRANS.TM.parfor.xxxx.location = 'local';
F1_TRANS.TM.parfor.xxxx.reOpenIfOpen = 0;     % =1:close and open with TM.parfor.perm.number at start, =0:keep open with the same workers if open 
F1_TRANS.TM.parfor.xxxx.closeAtEnd = 0;       % =1:close parpool after run, =0:keep open parpool after run 
F1_TRANS.c.eval.permut_number = 0;     % =0: no permutation test, >0: number of permutations
F1_TRANS.c.eval.permut_number_min = 0;     % =0: no permutation test, >0: number of permutations
F1_TRANS.TM.parfor.xxxx.nCores = 6;       % number of CPU cores for parfor (core or perm) option, =0:execution without parfor; >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
F1_TRANS.TM.parfor.xxxx.mode_core1_perm2 = 1;     % =1:CPU cores will be used for core loops (without permutations), =2:CPU cores will be used for parallelize permutations 

% Setup Parameters 3 (EEG and Features)
F1_TRANS.f.chanlocs_filename = 'Standard-10-20-Cap81.locs';
F1_TRANS.c.prep.EEG.rec.sr = 250;
F1_TRANS.c.prep.EEG.downsamp.sr = 125;
F1_TRANS.c.prep.EEG.import.chNumber = 32;
F1_TRANS.c.prep.EEG.import.trigCh = 34;
F1_TRANS.c.prep.EEG.import.chIDs = 2 : F1_TRANS.c.prep.EEG.import.chNumber+1;
F1_TRANS.c.prep.EEG.rec.ch.name = {'FP1';'FP2';'AF3';'AF4';'F7';'F3';'FZ';'F4';'F8';'FC5';'FC1';'FC2';'FC6'; ...
                'T7';'C3';'CZ';'C4';'T8';'CP5';'CP1';'CP2';'CP6';'P7';'P3';'PZ';'P4';'P8';'PO7';'PO3';'PO4';'PO8';'OZ'};
% F1_TRANS.c.prep.EEG.used.ch.name = F1_TRANS.c.prep.EEG.rec.ch.name;
F1_TRANS.c.prep.EEG.used.ch.name = {'F7';'F3';'FZ';'F4';'F8';'FC5';'FC1';'FC2';'FC6';'C3';'CZ';'C4';'CP5';'CP1';'CP2';'CP6';'P7';'P3';'PZ';'P4';'P8'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
F1_TRANS.c.prep.EEG.dummy.ch.name = '';
F1_TRANS.c.prep.EEG.filt.refFilt.usedMethod.non0_CAR1_Laplace2 = 0;
F1_TRANS.c.classSetup.band.usedIDs = 4:6;

% Setup Parameters 4 (Inner CV Parameter Sets)
% F1_TRANS.c.tt.cf.p.winSize.ms = [1000, 1000, 1000, 1000];
F1_TRANS.c.tt.cf.p.winSize.ms = 1000;
F1_TRANS.c.tt.cf.p.winStep.ms = 40;
F1_TRANS.c.tt.cf.p_options.CSP.selectedFilterPairNumber = [3, 3, 3, 3];
F1_TRANS.c.tt.cf.p_options.MI.quantization_level = [3, 3, 3, 3];
F1_TRANS.c.tt.cf.p_options.MI.out_featureNumberPerClass = [4, 6, 8, 10];

% Setup Parameters 5 (Trial Segmentation and Evaluation)
F1_TRANS.c.prep.trial.trig_PRE_ms = -3000;
F1_TRANS.c.prep.trial.trig_PST_ms = 4000;
F1_TRANS.c.tt.folds.outerFoldNumber = 6;
F1_TRANS.c.tt.folds.innerFoldNumber = 5;
F1_TRANS.c.prep.trial.eval.smoothDistance_ms = 100;
F1_TRANS.c.prep.trial.eval.ref_interval_ms = [-1000,0];
F1_TRANS.c.prep.trial.eval.task_interval_ms = [400,4000];

%% Option for Load a Stored Config for editing that instead of editing the Factory Default Config

w.m = questdlg('Select option:','Base config selection','Use factory default','Load stored config','Use factory default');
if isempty(w.m)     % Cancel/ESC 
    fprintf('Running: Canceled.\n')
    return
elseif strcmp(w.m,'Load stored config')
    tmp_dir = pwd;
    cd(F1_TRANS.root.c.f.dir.work)
    [wm_filename, wm_filepath] = uigetfile(strcat('cf_GUI_default.mat'),'Load config');
    if sum(wm_filename==0) && sum(wm_filepath==0)     % Cancel/ESC 
        cd(F1_TRANS.root.c.f.dir.code)
        fprintf('Running: Canceled.\n')
        return
    else
        load([wm_filepath, wm_filename]);
        cd(tmp_dir)
    end
end

%% Check for inputdlg

if ~isnan(str2double('1;2;3'))
    w.str2double = 1;
else
    w.str2double = 0;
end


%% Modify the Config

% Pre dialogue
%%%%%%%%%%%%%%
F1_TRANS.c.prep.EEG.rec.ch.name = func_strBased_from_cell(F1_TRANS.c.prep.EEG.rec.ch.name);
F1_TRANS.c.prep.EEG.used.ch.name = func_strBased_from_cell(F1_TRANS.c.prep.EEG.used.ch.name);
F1_TRANS.c.prep.EEG.dummy.ch.name = func_strBased_from_cell(F1_TRANS.c.prep.EEG.dummy.ch.name);


    % __________________
    %
    % Basis Setup dialog 1 (Datafile and Stored Outputs) for "FBCSP__cf"
    % __________________

% %     numLines=1;
% %     cellNames = { ...
% %                  'Name of the datafile (F1_TRANS.f.SourceDataName):' ...
% %                  'Ignore processed data =1, not=0 (for F1_TRANS.f.PreviousResultDir):' ...
% %                  'Subdir for Online: keep empty = not stored (F1_TRANS.f.T1_online_subSubDir):' ...
% %                  'Subdir for Param: keep empty = not stored (F1_TRANS.f.T1_param_subSubDir):' ...
% %                  'Subdir for PrData: keep empty = not stored (F1_TRANS.f.T1_prdata_subSubDir):' ...
% %                  'Subdir for Results: keep empty = not stored (F1_TRANS.f.T1_results_subSubDir):' ...
% %                 };
% %     default = { ...
% %                 F1_TRANS.f.SourceDataName, ...
% %                 num2str(F1_TRANS.XXX.SW.ignoreProcessdData1_useAllData0__for.f.PreviousResultDir), ...
% %                 F1_TRANS.f.T1_online_subSubDir, ...
% %                 F1_TRANS.f.T1_param_subSubDir, ...
% %                 F1_TRANS.f.T1_prdata_subSubDir, ...
% %                 F1_TRANS.f.T1_results_subSubDir, ...
% %               };
% %     w.m = inputdlg(cellNames,'Setup 1 (Datafile and Stored Outputs)', numLines, default);
% %     if isempty(w.m)     % Cancel/ESC 
% %         fprintf('Running: Canceled.\n')
% %         return
% %     elseif w.str2double == 1
% %       % if ~isempty(w.m)         % id not Cancel/ESC 
% %         F1_TRANS.f.SourceDataName = cell2mat(w.m(1));
% %         F1_TRANS.XXX.SW.ignoreProcessdData1_useAllData0__for.f.PreviousResultDir = str2double(cell2mat(w.m(2)));
% %         F1_TRANS.f.T1_online_subSubDir = cell2mat(w.m(3));
% %         F1_TRANS.f.T1_param_subSubDir = cell2mat(w.m(4));
% %         F1_TRANS.f.T1_prdata_subSubDir = cell2mat(w.m(5));
% %         F1_TRANS.f.T1_results_subSubDir = cell2mat(w.m(6));
% %       % end
% %     else
% %       % if ~isempty(w.m)         % if not Cancel/ESC 
% %         F1_TRANS.f.SourceDataName = cell2mat(w.m(1));
% %         F1_TRANS.XXX.SW.ignoreProcessdData1_useAllData0__for.f.PreviousResultDir = str2double(cell2mat(w.m(2)));
% %         F1_TRANS.f.T1_online_subSubDir = cell2mat(w.m(3));
% %         F1_TRANS.f.T1_param_subSubDir = cell2mat(w.m(4));
% %         F1_TRANS.f.T1_prdata_subSubDir = cell2mat(w.m(5));
% %         F1_TRANS.f.T1_results_subSubDir = cell2mat(w.m(6));
% %       % end
% %     end

    numLines=1;
    cellNames = { ...
                 'Name of the datafile (F1_TRANS.f.SourceDataName):' ...
                 'Ignore processed data =1, not=0 (for F1_TRANS.f.PreviousResultDir):' ...
                 'Resulted Online: =1:stored, =0:not (for F1_TRANS.f.T1_online_subSubDir):' ...
                 'Resulted Param: =1:stored, =0:not (for F1_TRANS.f.T1_param_subSubDir):' ...
                 'Resulted PrData: =1:stored, =0:not (for F1_TRANS.f.T1_prdata_subSubDir):' ...
                 'Resulted Results: =1:stored, =0:not (for F1_TRANS.f.T1_results_subSubDir):' ...
                };
    default = { ...
                F1_TRANS.f.SourceDataName, ...
                num2str(F1_TRANS.XXX.SW.ignoreProcessdData1_useAllData0__for.f.PreviousResultDir), ...
                num2str(F1_TRANS.XXX.SW.T1_online__stored), ...
                num2str(F1_TRANS.XXX.SW.T1_param__stored), ...
                num2str(F1_TRANS.XXX.SW.T1_prdata__stored), ...
                num2str(F1_TRANS.XXX.SW.T1_results__stored), ...
              };
    w.m = inputdlg(cellNames,'Setup 1 (Datafile and Stored Outputs)', numLines, default);
    if isempty(w.m)     % Cancel/ESC 
        fprintf('Running: Canceled.\n')
        return
    elseif w.str2double == 1
      % if ~isempty(w.m)         % if not Cancel/ESC 
        F1_TRANS.f.SourceDataName = cell2mat(w.m(1));
        F1_TRANS.XXX.SW.ignoreProcessdData1_useAllData0__for.f.PreviousResultDir = str2double(cell2mat(w.m(2)));
        F1_TRANS.XXX.SW.T1_online__stored = cell2mat(w.m(3));
        F1_TRANS.XXX.SW.T1_param__stored = cell2mat(w.m(4));
        F1_TRANS.XXX.SW.T1_prdata__stored = cell2mat(w.m(5));
        F1_TRANS.XXX.SW.T1_results__stored = cell2mat(w.m(6));
      % end
    else
      % if ~isempty(w.m)         % if not  Cancel/ESC
        F1_TRANS.f.SourceDataName = cell2mat(w.m(1));
        F1_TRANS.XXX.SW.ignoreProcessdData1_useAllData0__for.f.PreviousResultDir = str2double(cell2mat(w.m(2)));
        F1_TRANS.XXX.SW.T1_online__stored = str2double(cell2mat(w.m(3)));
        F1_TRANS.XXX.SW.T1_param__stored = str2double(cell2mat(w.m(4)));
        F1_TRANS.XXX.SW.T1_prdata__stored = str2double(cell2mat(w.m(5)));
        F1_TRANS.XXX.SW.T1_results__stored = str2double(cell2mat(w.m(6)));
      % end
    end

    % __________________
    %
    % Basis Setup dialog 2 (System and Environment) for FBCSP__cf + "FBCSP__cf_TT_A1_prep" + "TM.parfor..." part of "FBCSP__cf_TT_A2_FBCSP" 
    % __________________

    numLines=1;
    cellNames = { ...
                 'Close figures = 1, keep open = 0 (SW_close_figures):' ...
                 'All trials valid = 1, trial validation need = 0 (set.w.switch.tr.allValid):' ...
                 'Basic DA calculation = 1, balanced = 2 (c.SW.DA_calc_basic1_balanced2):' ...
                 'Save class labels =1, not = 0 (c.SW.store_classLabels_used):' ...
                 'Number of permutation for permutation test (c.eval.permut_number):' ...
                 'Minimum number of sucessful permutations (c.eval.permut_number_min):' ...
                 'Parallel cluster profile name (TM.parfor.xxxx.location):' ...
                 'Reopen parallel pool = 1, not = 0 (TM.parfor.xxxx.reOpenIfOpen):' ...
                 'Close parallel pool = 1, not = 0 (TM.parfor.xxxx.closeAtEnd):' ...
                 'CPU cores: =0:without parfor, >0:parfor used (TM.parfor.xxxx.nCores):' ...
                 '=1:nonPermut coreLoops, =2:perms+origData (M.parfor.xxxx.mode_core1_perm2):' ...
                };
    default = { ...
                num2str(F1_TRANS.SW_close_figures), ...
                num2str(F1_TRANS.set.w.switch.tr.allValid), ...
                num2str(F1_TRANS.c.SW.DA_calc_basic1_balanced2), ...
                num2str(F1_TRANS.c.SW.store_classLabels_used), ...
                num2str(F1_TRANS.c.eval.permut_number), ...
                num2str(F1_TRANS.c.eval.permut_number_min), ...
                num2str(F1_TRANS.TM.parfor.xxxx.location), ...
                num2str(F1_TRANS.TM.parfor.xxxx.reOpenIfOpen), ...
                num2str(F1_TRANS.TM.parfor.xxxx.closeAtEnd), ...
                num2str(F1_TRANS.TM.parfor.xxxx.nCores), ...
                num2str(F1_TRANS.TM.parfor.xxxx.mode_core1_perm2), ...
              };
    w.m = inputdlg(cellNames,'Setup 2 (System and Environment)', numLines, default);
    if isempty(w.m)     % Cancel/ESC 
        fprintf('Running: Canceled.\n')
        return
    elseif w.str2double == 1
      % if ~isempty(w.m)         % if not Cancel/ESC 
        F1_TRANS.SW_close_figures = str2double(cell2mat(w.m(1)));
        F1_TRANS.set.w.switch.tr.allValid = str2double(cell2mat(w.m(2)));
        F1_TRANS.c.SW.DA_calc_basic1_balanced2 = str2double(cell2mat(w.m(3)));
        F1_TRANS.c.SW.store_classLabels_used = str2double(cell2mat(w.m(4)));
        F1_TRANS.c.eval.permut_number = str2double(cell2mat(w.m(5)));
        F1_TRANS.c.eval.permut_number_min = str2double(cell2mat(w.m(6)));
        F1_TRANS.TM.parfor.xxxx.location = cell2mat(w.m(7));
        F1_TRANS.TM.parfor.xxxx.reOpenIfOpen = str2double(cell2mat(w.m(8)));
        F1_TRANS.TM.parfor.xxxx.closeAtEnd = str2double(cell2mat(w.m(9)));
        F1_TRANS.TM.parfor.xxxx.nCores = str2double(cell2mat(w.m(10)));
        F1_TRANS.TM.parfor.xxxx.mode_core1_perm2 = str2double(cell2mat(w.m(11)));
      % end
    else
      % if ~isempty(w.m)         % if not Cancel/ESC 
        F1_TRANS.SW_close_figures = str2num(cell2mat(w.m(1)));
        F1_TRANS.set.w.switch.tr.allValid = str2num(cell2mat(w.m(2)));
        F1_TRANS.c.SW.DA_calc_basic1_balanced2 = str2num(cell2mat(w.m(3)));
        F1_TRANS.c.SW.store_classLabels_used = str2num(cell2mat(w.m(4)));
        F1_TRANS.c.eval.permut_number = str2num(cell2mat(w.m(5)));
        F1_TRANS.c.eval.permut_number_min = str2num(cell2mat(w.m(6)));
        F1_TRANS.TM.parfor.xxxx.location = cell2mat(w.m(7));
        F1_TRANS.TM.parfor.xxxx.reOpenIfOpen = str2num(cell2mat(w.m(8)));
        F1_TRANS.TM.parfor.xxxx.closeAtEnd = str2num(cell2mat(w.m(9)));
        F1_TRANS.TM.parfor.xxxx.nCores = str2num(cell2mat(w.m(10)));
        F1_TRANS.TM.parfor.xxxx.mode_core1_perm2 = str2num(cell2mat(w.m(11)));
      % end
    end

    % __________________
    %
    % Basis Setup dialog 3 (EEG and Features) for "FBCSP__cf_TT_A1_prep)"
    % __________________

    numLines=1;
    cellNames = { ...
                 'Filename of the channel location file (F1_TRANS.f.chanlocs_filename):' ...
                 'EEG sampling rate [Hz] (c.prep.EEG.rec.sr):' ...
                 'Downsampled rate [Hz] (c.prep.EEG.downsamp.sr):' ...
                 'Number of recorded EEG channels (c.prep.EEG.import.chNumber):' ...
                 'c.prep.EEG.import.chIDs:' ...
                 'Trigger channel ID (c.prep.EEG.import.trigCh):' ...
                 'Names of the recorded EEG channel (c.prep.EEG.rec.ch.name):' ...
                 'Names of the used EEG channel (c.prep.EEG.used.ch.name):' ...
                 'Names of the dummy channel (c.prep.EEG.dummy.ch.name):' ...
                 'Reference filter =0:witout a ref.filter, =1:CAR (c.prep.EEG.filt.refFilt.usedMethod.non0_CAR1_..):' ...
                 'Used band IDs (c.classSetup.band.usedIDs):' ...
                };
    default = { ...
                F1_TRANS.f.chanlocs_filename, ...
                num2str(F1_TRANS.c.prep.EEG.rec.sr), ...
                num2str(F1_TRANS.c.prep.EEG.downsamp.sr), ...
                num2str(F1_TRANS.c.prep.EEG.import.chNumber), ...
                num2str(F1_TRANS.c.prep.EEG.import.chIDs), ...
                num2str(F1_TRANS.c.prep.EEG.import.trigCh), ...
                F1_TRANS.c.prep.EEG.rec.ch.name, ...
                F1_TRANS.c.prep.EEG.used.ch.name, ...
                F1_TRANS.c.prep.EEG.dummy.ch.name, ...
                num2str(F1_TRANS.c.prep.EEG.filt.refFilt.usedMethod.non0_CAR1_Laplace2), ...
                num2str(F1_TRANS.c.classSetup.band.usedIDs), ...
              };
    w.m = inputdlg(cellNames,'Setup 3 (EEG and Features)', numLines, default);
    if isempty(w.m)     % Cancel/ESC 
        fprintf('Running: Canceled.\n')
        return
    elseif w.str2double == 1
      % if ~isempty(w.m)         % if not Cancel/ESC 
        F1_TRANS.f.chanlocs_filename = cell2mat(w.m(1));
        F1_TRANS.c.prep.EEG.rec.sr = str2double(cell2mat(w.m(2)));
        F1_TRANS.c.prep.EEG.downsamp.sr = str2double(cell2mat(w.m(3)));
        F1_TRANS.c.prep.EEG.import.chNumber = str2double(cell2mat(w.m(4)));
        F1_TRANS.c.prep.EEG.import.chIDs = str2double(cell2mat(w.m(5)));
        F1_TRANS.c.prep.EEG.import.trigCh = str2double(cell2mat(w.m(6)));
        F1_TRANS.c.prep.EEG.rec.ch.name = cell2mat(w.m(7));
        F1_TRANS.c.prep.EEG.used.ch.name = cell2mat(w.m(8));
        F1_TRANS.c.prep.EEG.dummy.ch.name = cell2mat(w.m(9));
        F1_TRANS.c.prep.EEG.filt.refFilt.usedMethod.non0_CAR1_Laplace2 = str2double(cell2mat(w.m(10)));
        F1_TRANS.c.classSetup.band.usedIDs = str2double(cell2mat(w.m(11)));
      % end
    else
      % if ~isempty(w.m)         % if not Cancel/ESC 
        F1_TRANS.f.chanlocs_filename = cell2mat(w.m(1));
        F1_TRANS.c.prep.EEG.rec.sr = str2num(cell2mat(w.m(2)));
        F1_TRANS.c.prep.EEG.downsamp.sr = str2num(cell2mat(w.m(3)));
        F1_TRANS.c.prep.EEG.import.chNumber = str2num(cell2mat(w.m(4)));
        F1_TRANS.c.prep.EEG.import.chIDs = str2num(cell2mat(w.m(5)));
        F1_TRANS.c.prep.EEG.import.trigCh = str2num(cell2mat(w.m(6)));
        F1_TRANS.c.prep.EEG.rec.ch.name = cell2mat(w.m(7));
        F1_TRANS.c.prep.EEG.used.ch.name = cell2mat(w.m(8));
        F1_TRANS.c.prep.EEG.dummy.ch.name = cell2mat(w.m(9));
        F1_TRANS.c.prep.EEG.filt.refFilt.usedMethod.non0_CAR1_Laplace2 = str2num(cell2mat(w.m(10)));
        F1_TRANS.c.classSetup.band.usedIDs = str2num(cell2mat(w.m(11)));
      % end
    end

    % __________________
    %
    % Basis Setup dialog 4 (Inner CV Parameter Sets) for "c.tt.cf.p..." part of "FBCSP__cf_TT_A2_FBCSP"
    % __________________

    numLines=1;
    cellNames = { ...
                 'Classification window size [ms] (c.tt.cf.p.winSize.ms):' ...
                 'Classification window step [ms] (c.tt.cf.p.winStep.ms):' ...
                 'The number of selected CSP filter pairs (c.tt.cf.p_options.CSP.selectedFilterPairNumber):' ...
                 'The number of quantization levels (c.tt.cf.p_options.MI.quantization_level):' ...
                 'The number of selected MI features (c.tt.cf.p_options.MI.out_featureNumberPerClass):' ...
                };
    default = { ...
                num2str(F1_TRANS.c.tt.cf.p.winSize.ms), ...
                num2str(F1_TRANS.c.tt.cf.p.winStep.ms), ...
                num2str(F1_TRANS.c.tt.cf.p_options.CSP.selectedFilterPairNumber), ...
                num2str(F1_TRANS.c.tt.cf.p_options.MI.quantization_level), ...
                num2str(F1_TRANS.c.tt.cf.p_options.MI.out_featureNumberPerClass), ...
              };
    w.m = inputdlg(cellNames,'Setup 4 (Inner CV Parameter Sets)', numLines, default);
    if isempty(w.m)     % Cancel/ESC 
        fprintf('Running: Canceled.\n')
        return
    elseif w.str2double == 1
      % if ~isempty(w.m)         % if not Cancel/ESC 
        F1_TRANS.c.tt.cf.p.winSize.ms = str2double(cell2mat(w.m(1)));
        F1_TRANS.c.tt.cf.p.winStep.ms = str2double(cell2mat(w.m(2)));
        F1_TRANS.c.tt.cf.p_options.CSP.selectedFilterPairNumber = str2double(cell2mat(w.m(3)));
        F1_TRANS.c.tt.cf.p_options.MI.quantization_level = str2double(cell2mat(w.m(4)));
        F1_TRANS.c.tt.cf.p_options.MI.out_featureNumberPerClass = str2double(cell2mat(w.m(5)));
      % end
    else
      % if ~isempty(w.m)         % if not Cancel/ESC 
        F1_TRANS.c.tt.cf.p.winSize.ms = str2num(cell2mat(w.m(1)));
        F1_TRANS.c.tt.cf.p.winStep.ms = str2num(cell2mat(w.m(2)));
        F1_TRANS.c.tt.cf.p_options.CSP.selectedFilterPairNumber = str2num(cell2mat(w.m(3)));
        F1_TRANS.c.tt.cf.p_options.MI.quantization_level = str2num(cell2mat(w.m(4)));
        F1_TRANS.c.tt.cf.p_options.MI.out_featureNumberPerClass = str2num(cell2mat(w.m(5)));
      % end
    end

    % __________________
    %
    % Basis Setup dialog 5 (Trial Segmentation and Evaluation) for "FBCSP__cf_TT_A1_prep)"
    % __________________

    numLines=1;
    cellNames = { ...
                 'Epoch pre ms refered to the trigger (c.prep.trial.trig_PRE_ms):' ...
                 'Epoch post ms refered to the trigger (c.prep.trial.trig_PST_ms):' ...
                 'Number of the outer CV folds (F1_TRANS.c.tt.folds.outerFoldNumber):' ...
                 'Number of the inner CV folds (F1_TRANS.c.tt.folds.innerFoldNumber):' ...
                 'Half width of DA smoothing window [ms] (c.prep.trial.eval.smoothDistance_ms):' ...
                 'Ref peak detection search interval [ms] (c.prep.trial.eval.ref_interval_ms):' ...
                 'Task peak detection search interval [ms] (c.prep.trial.eval.task_interval_ms):' ...
                };
    default = { ...
                num2str(F1_TRANS.c.prep.trial.trig_PRE_ms), ...
                num2str(F1_TRANS.c.prep.trial.trig_PST_ms), ...
                num2str(F1_TRANS.c.tt.folds.outerFoldNumber), ...
                num2str(F1_TRANS.c.tt.folds.innerFoldNumber), ...
                num2str(F1_TRANS.c.prep.trial.eval.smoothDistance_ms), ...
                num2str(F1_TRANS.c.prep.trial.eval.ref_interval_ms), ...
                num2str(F1_TRANS.c.prep.trial.eval.task_interval_ms), ...
              };
    w.m = inputdlg(cellNames,'Setup 5 (Trial Segmentation and Evaluation)', numLines, default);
    if isempty(w.m)     % Cancel/ESC 
        fprintf('Running: Canceled.\n')
        return
    elseif w.str2double == 1
      % if ~isempty(w.m)         % if not Cancel/ESC 
        F1_TRANS.c.prep.trial.trig_PRE_ms = str2double(cell2mat(w.m(1)));
        F1_TRANS.c.prep.trial.trig_PST_ms = str2double(cell2mat(w.m(2)));
        F1_TRANS.c.tt.folds.outerFoldNumber = str2double(cell2mat(w.m(3)));
        F1_TRANS.c.tt.folds.innerFoldNumber = str2double(cell2mat(w.m(4)));
        F1_TRANS.c.prep.trial.eval.smoothDistance_ms = str2double(cell2mat(w.m(5)));
        F1_TRANS.c.prep.trial.eval.ref_interval_ms = str2double(cell2mat(w.m(6)));
        F1_TRANS.c.prep.trial.eval.task_interval_ms = str2double(cell2mat(w.m(7)));
      % end
    else
      % if ~isempty(w.m)         % if not Cancel/ESC 
        F1_TRANS.c.prep.trial.trig_PRE_ms = str2num(cell2mat(w.m(1)));
        F1_TRANS.c.prep.trial.trig_PST_ms = str2num(cell2mat(w.m(2)));
        F1_TRANS.c.tt.folds.outerFoldNumber = str2num(cell2mat(w.m(3)));
        F1_TRANS.c.tt.folds.innerFoldNumber = str2num(cell2mat(w.m(4)));
        F1_TRANS.c.prep.trial.eval.smoothDistance_ms = str2num(cell2mat(w.m(5)));
        F1_TRANS.c.prep.trial.eval.ref_interval_ms = str2num(cell2mat(w.m(6)));
        F1_TRANS.c.prep.trial.eval.task_interval_ms = str2num(cell2mat(w.m(7)));
      % end
    end

% Post dialogue
%%%%%%%%%%%%%%%
F1_TRANS.c.prep.EEG.rec.ch.name = func_strBased_to_cell(F1_TRANS.c.prep.EEG.rec.ch.name);
F1_TRANS.c.prep.EEG.used.ch.name = func_strBased_to_cell(F1_TRANS.c.prep.EEG.used.ch.name);
F1_TRANS.c.prep.EEG.dummy.ch.name = func_strBased_to_cell(F1_TRANS.c.prep.EEG.dummy.ch.name);


%% Save Config

    tmp_dir = pwd;
    % cd(F1_TRANS.root.c.f.dir.work)
    cd(tmp_F1_TRANS.root.c.f.dir.work)
%     [wm_filename, wm_filepath] = uigetfile(strcat('cf_GUI_default.mat'),'Save config');
    [wm_filename, wm_filepath] = uiputfile(strcat('cf_GUI_default.mat'),'Save config');
    if sum(wm_filename==0) && sum(wm_filepath==0)     % Cancel/ESC 
        cd(F1_TRANS.root.c.f.dir.code)
        fprintf('Running: Canceled.\n')
        return
    else
        w_file = [wm_filepath, wm_filename];
        save(w_file,'F1_TRANS','-v7.3');
        cd(tmp_dir)
    end
    
    
fprintf('Running: Finished\n\n');



%% Functions

function wm0 = func_strBased_from_cell(IN_str)
    wm0 = '';
    for wm1 = 1 : size(IN_str,1)
      wm0 = [wm0,';',IN_str{wm1,1}];
    end
    if ~isempty(wm0)
      wm0 = wm0(1,2:end);
    end
end

function wm0 = func_strBased_to_cell(IN_str)
    if isempty(IN_str)
      wm0 = '';
    else
      wm1 = strfind(IN_str,',');
      wm2 = strfind(IN_str,';');
      wm3 = [wm1,wm2];
      if isempty(wm3)
        wm0{1,1} = IN_str;
      else
        wm0{1,1} = IN_str(1:wm3(1,1)-1);
        for wm4 = 1 : size(wm3,2)
          try
            wm0{wm4+1,1} = IN_str(wm3(1,wm4)+1:wm3(1,wm4+1)-1);
          catch
            wm0{wm4+1,1} = IN_str(wm3(1,wm4)+1:end);
          end
        end
      end
    end
end



%% Comments






