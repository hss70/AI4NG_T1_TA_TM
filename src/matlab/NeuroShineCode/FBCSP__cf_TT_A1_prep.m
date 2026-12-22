% Config file for
% Filter-bank common spatial patterns (FBCSP) framework

% Input structures

% Output structures

% REQUIRESTMENT: Matlab
% Copyright(c)2026 Attila Korik, https://researchportal.bath.ac.uk/en/persons/attila-korik


%% VA Setup (A1 prep)

VA_TRANS.SW = true;     % =1 need for transfer required VA_TRANS parameters in called process codes
VA_TRANS.SW_print_trainTest_details = 0;     % =1: detailedmessages printed during trainTest code run, =0: the trainTest code run without printing detailed messages 
VA_TRANS.SW_close_figures = 1;     % =1: close result figures after plotted and saved, =0: keep open the figures

VA_TRANS.c.SW.DA_calc_basic1_balanced2 = 2;     % =1: basic (unbalanced) DA calculated using 100*(ok/all) option, =2: balanced DA calculated 100*((ok_class1/all_class1)/2 + (ok_class1/all_class1)/2)
VA_TRANS.c.SW.store_classLabels_used = 0;     % =0: not used, =1: store target and decoded classes for trials were used in trainTest 

VA_TRANS.c.eval.permut_number = 0;     % =0: no permutation test, >0: number of permutations
% VA_TRANS.c.eval.permut_number = 1;     % =0: no permutation test, >0: number of permutations
% VA_TRANS.c.eval.permut_number = 2;     % =0: no permutation test, >0: number of permutations
% VA_TRANS.c.eval.permut_number = 3;     % =0: no permutation test, >0: number of permutations
% VA_TRANS.c.eval.permut_number = 7;     % =0: no permutation test, >0: number of permutations
% VA_TRANS.c.eval.permut_number = 100;     % =0: no permutation test, >0: number of permutations

VA_TRANS.c.eval.permut_number_min = 0;     % =0: no permutation test, >0: number of permutations
% VA_TRANS.c.eval.permut_number_min = 1;     % =0: no permutation test, >0: number of permutations
% VA_TRANS.c.eval.permut_number_min = 2;     % =0: no permutation test, >0: number of permutations
% VA_TRANS.c.eval.permut_number_min = 5;     % =0: no permutation test, >0: number of permutations
% VA_TRANS.c.eval.permut_number_min = 40;     % =0: no permutation test, >0: number of permutations

% V1_TRANS.f.HomeDir = '<local-path>';
if FBCSP_isCloud()
  V1_TRANS.f.HomeDir = getenv('HOME_DIR');    % Cloud: set by the container (e.g. /app/work)
else
  tmp_dir = pwd; cd ..; V1_TRANS.f.HomeDir = pwd; cd(tmp_dir); clearvars tmp_dir
end

% % % % VA_TRANS.f.dataDir = [V1_TRANS.f.HomeDir,'\Work\TMP Data'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % =1: task VS relax classification pair used      
% % % % VA_TRANS.f.workDir = [V1_TRANS.f.HomeDir,'\Work'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % =1: task VS relax classification pair used      
% % % % VA_TRANS.f.baseDir = [VA_TRANS.f.workDir,'\TrainTest'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % =1: task VS relax classification pair used      
VA_TRANS.f.dataDir = [V1_TRANS.f.HomeDir, filesep, 'Work', filesep, 'TMP Data'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % =1: task VS relax classification pair used      
VA_TRANS.f.workDir = [V1_TRANS.f.HomeDir, filesep, 'Work'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % =1: task VS relax classification pair used      
VA_TRANS.f.baseDir = [VA_TRANS.f.workDir, filesep, 'TrainTest'];   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % =1: task VS relax classification pair used      
% % % % VA_TRANS.f.classSubDir{1} = '01 LR';
% % % % VA_TRANS.f.classSubDir{2} = '02 FR';
% % % % VA_TRANS.f.classSubDir{3} = '03 LF';
VA_TRANS.f.classSubDir{1} = 'EEG';
VA_TRANS.f.SW.task_vs_relax_CP_used = 0;   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % =1: task VS relax classification pair used      
% % % % VA_TRANS.f.SW.task_vs_relax_CP_used = 1;   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! % =1: task VS relax classification pair used      
% % % % if VA_TRANS.f.SW.task_vs_relax_CP_used
% % % %     VA_TRANS.f.classSubDir{4} = '04 TX';
% % % % end
% % VA_TRANS.f.A09_EEG_validation.subDir = 'A09 EEG validation';
% % VA_TRANS.f.A10_offlineClass_prep.subDir = 'A10 offlineClass EEG prep';
% % VA_TRANS.f.A10B_offlineTrial_validation.subDir = 'A10B offlineTrial validation';
% % VA_TRANS.f.A11_offlineClass_classSetup.subDir = 'A11 offlineClass classSetup';
VA_TRANS.f.A09_EEG_validation.subDir = 'Prep plus';
VA_TRANS.f.A10_offlineClass_prep.subDir = 'Prep plus';
VA_TRANS.f.A10B_offlineTrial_validation.subDir = 'Prep plus';
VA_TRANS.f.A11_offlineClass_classSetup.subDir = 'Prep plus';

VA_TRANS.f.FBCSP_offline_trainTest_taskManager.subDir = '+ FBCSP';
% VA_TRANS.f.chanlocs_path = '<local-path>';
VA_TRANS.f.chanlocs_dir = VA_TRANS.f.baseDir;
VA_TRANS.f.chanlocs_filename = 'Standard-10-20-Cap81.locs';

% VA_TRANS.autorun.used.subjects = 1:10;
% VA_TRANS.autorun.used.subjects = [2,5,11];
% % VA_TRANS.autorun.used.subjects = 12;     	% !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
VA_TRANS.autorun.used.subjects = 1;     	% !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.autorun.used.sessions = 1:3;
% % VA_TRANS.autorun.used.sessions = 5;         % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
VA_TRANS.autorun.used.sessions = 1;         % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.classSetup.band.usedIDs = 1:6;         % from preprocessed EEG data with these bandIDs will be used for trainTest
% VA_TRANS.c.classSetup.band.usedIDs = [11,12,2,3];         % from preprocessed EEG data with these bandIDs will be used for trainTest
% VA_TRANS.c.classSetup.band.usedIDs = [12,2,3,4];         % from preprocessed EEG data with these bandIDs will be used for trainTest
% VA_TRANS.c.classSetup.band.usedIDs = 1:4;         % from preprocessed EEG data with these bandIDs will be used for trainTest
% VA_TRANS.c.classSetup.band.usedIDs = 2:5;   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!          % from preprocessed EEG data with these bandIDs will be used for trainTest
% VA_TRANS.c.classSetup.band.usedIDs = 3:6;   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!          % from preprocessed EEG data with these bandIDs will be used for trainTest
VA_TRANS.c.classSetup.band.usedIDs = 4:6;   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!          % from preprocessed EEG data with these bandIDs will be used for trainTest
if FBCSP_isCloud
    VA_TRANS.c.classSetup.band.usedIDs = 3:6;   % cloud: same 4 bands as Neubiq (adds bandID 3)
end
% VA_TRANS.c.classSetup.band.usedIDs = 3:5;   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!          % from preprocessed EEG data with these bandIDs will be used for trainTest

VA_TRANS.set.w.switch.tr.allValid = 1;      % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 

VA_TRANS.c.prep.EEG.rec.sr = 250;           % Recorded sampling rate    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.rec.sr = 125;           % Recorded sampling rate    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.downsamp.sr = 250;           % Sampling rate for downsampling    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
VA_TRANS.c.prep.EEG.downsamp.sr = 125;           % Sampling rate for downsampling    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 

% % g.Nautilus 16 channels 10-20 setup:       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.import.chNumber = 16;   
% VA_TRANS.c.prep.EEG.import.trigCh = 18;
% VA_TRANS.c.prep.EEG.import.chIDs = 2 : VA_TRANS.c.prep.EEG.import.chNumber+1;
% VA_TRANS.c.prep.EEG.rec.ch.name = {'FP1';'FP2';'F3';'FZ';'F4';'T7';'C3';'CZ';'C4';'T8';'P3';'PZ';'P4';'PO7';'PO8';'OZ'};
% VA_TRANS.c.prep.EEG.used.ch.name = VA_TRANS.c.prep.EEG.rec.ch.name;       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.used.ch.name = {'FP1';'FP2';'F3';'FZ';'F4';'C3';'CZ';'C4';'P3';'PZ';'P4';'PO7';'PO8'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.used.ch.name = {'F3';'FZ';'F4';'C3';'CZ';'C4';'P3';'PZ';'P4'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.dummy.ch.name = '';    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.dummy.ch.name = {'FP1';'FP2';'T7';'T8';'PO7';'PO8';'OZ'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 

% % g.Nautilus 32 channels 10-20 setup:       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
VA_TRANS.c.prep.EEG.import.chNumber = 32;
VA_TRANS.c.prep.EEG.import.trigCh = 34;
VA_TRANS.c.prep.EEG.import.chIDs = 2 : VA_TRANS.c.prep.EEG.import.chNumber+1;
VA_TRANS.c.prep.EEG.rec.ch.name = {'FP1';'FP2';'AF3';'AF4';'F7';'F3';'FZ';'F4';'F8';'FC5';'FC1';'FC2';'FC6'; ...
                'T7';'C3';'CZ';'C4';'T8';'CP5';'CP1';'CP2';'CP6';'P7';'P3';'PZ';'P4';'P8';'PO7';'PO3';'PO4';'PO8';'OZ'};
% VA_TRANS.c.prep.EEG.used.ch.name = VA_TRANS.c.prep.EEG.rec.ch.name;       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
VA_TRANS.c.prep.EEG.used.ch.name = {'F7';'F3';'FZ';'F4';'F8';'FC5';'FC1';'FC2';'FC6';'C3';'CZ';'C4';'CP5';'CP1';'CP2';'CP6';'P7';'P3';'PZ';'P4';'P8'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.used.ch.name = {'F7';'F3';'FZ';'F4';'F8';'FC5';'FC1';'FC2';'FC6';'C3';'CZ';'C4';'CP5';'CP1';'CP2';'CP6';'P7';'P3';'PZ';     'P8'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.used.ch.name = {'F7';'F3';'FZ';'F4';'F8';'FC5';'FC1';'FC2';'FC6';'C3';'CZ';'C4';'CP5';'CP1';'CP2';'CP6'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
VA_TRANS.c.prep.EEG.dummy.ch.name = '';    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.dummy.ch.name = {'FP1';'FP2';'T7';'T8';'PO7';'PO8';'OZ'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 

% % % spec 8 channels setup:       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.import.chNumber = 8;
% VA_TRANS.c.prep.EEG.import.trigCh = 10;
% VA_TRANS.c.prep.EEG.import.chIDs = 2 : VA_TRANS.c.prep.EEG.import.chNumber+1;
% VA_TRANS.c.prep.EEG.rec.ch.name = {'FC4';'FCZ';'FC3';'C3';'C6';'C5';'C4';'CZ'};
% VA_TRANS.c.prep.EEG.used.ch.name = VA_TRANS.c.prep.EEG.rec.ch.name;       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.used.ch.name = {'FC4';'FCZ';'FC3';    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.dummy.ch.name = '';    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.dummy.ch.name = {'FP1';'FP2';'T7';'T8';'PO7';'PO8';'OZ'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 

% % FlexEEG 3 channels 10-20 setup:       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.import.chNumber = 3;   
% VA_TRANS.c.prep.EEG.import.trigCh = VA_TRANS.c.prep.EEG.import.chNumber + 1;
% VA_TRANS.c.prep.EEG.import.chIDs = 1 : VA_TRANS.c.prep.EEG.import.chNumber;
% VA_TRANS.c.prep.EEG.rec.ch.name = {'C3';'CZ';'C4'};
% VA_TRANS.c.prep.EEG.used.ch.name = VA_TRANS.c.prep.EEG.rec.ch.name;       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.used.ch.name = {'FP1';'FP2';'F3';'FZ';'F4';'C3';'CZ';'C4';'P3';'PZ';'P4';'PO7';'PO8'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.used.ch.name = {'F3';'FZ';'F4';'C3';'CZ';'C4';'P3';'PZ';'P4'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.dummy.ch.name = {'F3';'FZ';'F4';'P3';'PZ';'P4';'T7';'T8'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.dummy.ch.name = {'F3';'F4';'T7';'T8';'P3';'P4'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.dummy.ch.name = {'FP1';'FP2';'T7';'T8';'PO7';'PO8';'OZ'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 

% % FlexEEG 8 channels 10-20 setup:       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.import.chNumber = 8;   
% VA_TRANS.c.prep.EEG.import.trigCh = VA_TRANS.c.prep.EEG.import.chNumber + 1;
% VA_TRANS.c.prep.EEG.import.chIDs = 1 : VA_TRANS.c.prep.EEG.import.chNumber;
% VA_TRANS.c.prep.EEG.rec.ch.name = {'C3';'CZ';'C4';'P3';'O1';'P7';'OZ';'PZ'};
% VA_TRANS.c.prep.EEG.used.ch.name = VA_TRANS.c.prep.EEG.rec.ch.name;       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.used.ch.name = {'FP1';'FP2';'F3';'FZ';'F4';'C3';'CZ';'C4';'P3';'PZ';'P4';'PO7';'PO8'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.used.ch.name = {'F3';'FZ';'F4';'C3';'CZ';'C4';'P3';'PZ';'P4'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % % % VA_TRANS.c.prep.EEG.dummy.ch.name = {'F3';'FZ';'F4';'P3';'PZ';'P4';'T7';'T8'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.dummy.ch.name = {'F3';'FZ';'F4';'T7';'T8'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.dummy.ch.name = {'FP1';'FP2';'T7';'T8';'PO7';'PO8';'OZ'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 

% % FlexEEG MIF 8 channels 10-20 setup:       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.import.chNumber = 8;   
% VA_TRANS.c.prep.EEG.import.trigCh = VA_TRANS.c.prep.EEG.import.chNumber + 1;
% VA_TRANS.c.prep.EEG.import.chIDs = 1 : VA_TRANS.c.prep.EEG.import.chNumber;
% VA_TRANS.c.prep.EEG.rec.ch.name = {'C4';'C6';'C2';'CZ';'FZ';'C1';'C3';'C5'};
% VA_TRANS.c.prep.EEG.used.ch.name = VA_TRANS.c.prep.EEG.rec.ch.name;       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.used.ch.name = {'FP1';'FP2';'F3';'FZ';'F4';'C3';'CZ';'C4';'P3';'PZ';'P4';'PO7';'PO8'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.used.ch.name = {'F3';'FZ';'F4';'C3';'CZ';'C4';'P3';'PZ';'P4'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % % % % VA_TRANS.c.prep.EEG.dummy.ch.name = {'F3';'FZ';'F4';'P3';'PZ';'P4';'T7';'T8'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.dummy.ch.name = {'FP1';'FP2';'F7';'F8';'T7';'T8';'P3';'P4'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.dummy.ch.name = {'FP1';'FP2';'T7';'T8';'PO7';'PO8';'OZ'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 

% % % FlexEEG 3b [1-3,4] channels setup:       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.import.chNumber = 3;
% VA_TRANS.c.prep.EEG.import.trigCh = 4;
% % VA_TRANS.c.prep.EEG.import.chIDs = 2 : VA_TRANS.c.prep.EEG.import.chNumber+1;
% VA_TRANS.c.prep.EEG.import.chIDs = 1 : VA_TRANS.c.prep.EEG.import.chNumber;
% VA_TRANS.c.prep.EEG.rec.ch.name = {'C3';'CZ';'C4'};
% VA_TRANS.c.prep.EEG.used.ch.name = VA_TRANS.c.prep.EEG.rec.ch.name;       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.used.ch.name = {'FC4';'FCZ';'FC3';    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.dummy.ch.name = '';    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.dummy.ch.name = {'F3';'FZ';'F4';'T7';'T8';'P3';'PZ';'P4'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 

% % % FlexEEG 8b [1-8,9] channels setup:       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.import.chNumber = 8;
% VA_TRANS.c.prep.EEG.import.trigCh = 9;
% % VA_TRANS.c.prep.EEG.import.chIDs = 2 : VA_TRANS.c.prep.EEG.import.chNumber+1;
% VA_TRANS.c.prep.EEG.import.chIDs = 1 : VA_TRANS.c.prep.EEG.import.chNumber;
% VA_TRANS.c.prep.EEG.rec.ch.name = {'C4';'C6';'C2';'CZ';'C1';'FCZ';'C3';'C5'};   %{'FCZ';'C5';'C3';'C1';'CZ';'C2';'C4';'C6'}
% VA_TRANS.c.prep.EEG.used.ch.name = VA_TRANS.c.prep.EEG.rec.ch.name;       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.used.ch.name = {'FC4';'FCZ';'FC3';    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.dummy.ch.name = '';    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.dummy.ch.name = {'AF3';'AF4';'F5';'F6';'P5';'PZ';'P6'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 

% % % FlexEEG 5m [1-5,6] channels setup:       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.import.chNumber = 5;
% VA_TRANS.c.prep.EEG.import.trigCh = 6;
% % VA_TRANS.c.prep.EEG.import.chIDs = 2 : VA_TRANS.c.prep.EEG.import.chNumber+1;
% VA_TRANS.c.prep.EEG.import.chIDs = 1 : VA_TRANS.c.prep.EEG.import.chNumber;
% VA_TRANS.c.prep.EEG.rec.ch.name = {'P3';'O1';'P7';'OZ';'PZ'};   %{'P3';'PZ';'P7';'O1';'OZ'}
% VA_TRANS.c.prep.EEG.used.ch.name = VA_TRANS.c.prep.EEG.rec.ch.name;       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.used.ch.name = {'FC4';'FCZ';'FC3';    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.dummy.ch.name = '';    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.dummy.ch.name = {'T7';'C3';'CZ';'C4';'P4';'O2'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 

% % % FlexEEG 5m [4-8,9] channels setup:       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.import.chNumber = 5;
% VA_TRANS.c.prep.EEG.import.trigCh = 9;
% % VA_TRANS.c.prep.EEG.import.chIDs = 2 : VA_TRANS.c.prep.EEG.import.chNumber+1;
% VA_TRANS.c.prep.EEG.import.chIDs = 1+3 : VA_TRANS.c.prep.EEG.import.chNumber+3;
% VA_TRANS.c.prep.EEG.rec.ch.name = {'P3';'O1';'P7';'OZ';'PZ'};   %{'P3';'PZ';'P7';'O1';'OZ'}
% VA_TRANS.c.prep.EEG.used.ch.name = VA_TRANS.c.prep.EEG.rec.ch.name;       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.used.ch.name = {'FC4';'FCZ';'FC3';    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.dummy.ch.name = '';    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.dummy.ch.name = {'T7';'C3';'CZ';'C4';'P4';'O2'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 

% % % FlexEEG 3b5m [1-8,9] channels setup:       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.import.chNumber = 8;
% VA_TRANS.c.prep.EEG.import.trigCh = 9;
% % VA_TRANS.c.prep.EEG.import.chIDs = 2 : VA_TRANS.c.prep.EEG.import.chNumber+1;
% VA_TRANS.c.prep.EEG.import.chIDs = 1 : VA_TRANS.c.prep.EEG.import.chNumber;
% VA_TRANS.c.prep.EEG.rec.ch.name = {'C3';'CZ';'C4';'P3';'O1';'P7';'OZ';'PZ'};   %{'C3';'CZ';'C4';'P7';'P3';'PZ';'O1';'OZ'}
% VA_TRANS.c.prep.EEG.used.ch.name = VA_TRANS.c.prep.EEG.rec.ch.name;       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.used.ch.name = {'FC4';'FCZ';'FC3';    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% VA_TRANS.c.prep.EEG.dummy.ch.name = '';    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % VA_TRANS.c.prep.EEG.dummy.ch.name = {'F3';'FZ';'F4';'FT7';'FT8';'T7';'T8';'TP8';'P4';'O2'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 

if ~exist('STACK')
  VA_TRANS = config_modification('',V1_TRANS, VA_TRANS);
else
  VA_TRANS = config_modification(STACK,'', VA_TRANS);
end

% % % Neurosensi training
% % VA_TRANS.c.prep.trial.trig_PRE_ms = -3000;    % -CLWinSize -priorSec (-instructionLenght) 
% % VA_TRANS.c.prep.trial.trig_PST_ms = 7000;
% % VA_TRANS.c.prep.trial.eval.smoothDistance_ms = 100;
% % VA_TRANS.c.prep.trial.eval.ref_interval_ms = [-1000,0];     % refPeakDA_searchInterval_basedOnTrig_ms
% % VA_TRANS.c.prep.trial.eval.task_interval_ms = [400,7000];   % taskPeakDA_searchInterval_basedOnTrig_ms
% 
% Offline 2-class training
VA_TRANS.c.prep.trial.trig_PRE_ms = -3000;    % -CLWinSize -priorSec (-instructionLenght) 
VA_TRANS.c.prep.trial.trig_PST_ms = 4000;
VA_TRANS.c.prep.trial.eval.smoothDistance_ms = 100;     % half width of the smoothing window
VA_TRANS.c.prep.trial.eval.ref_interval_ms = [-1000,0];     % refPeakDA_searchInterval_basedOnTrig_ms
VA_TRANS.c.prep.trial.eval.task_interval_ms = [400,4000];   % taskPeakDA_searchInterval_basedOnTrig_ms


VA_TRANS.c.prep.EEG.filt.refFilt.usedMethod.non0_CAR1_Laplace2 = 0;       % used reference filter: =0:notUsed, =1:CAR, ((=2:Laplace))
VA_TRANS.c.prep.EEG.filt.bandFilt.usedFeature_bandpass1_bandpower2 = 1;     % =1:bandpass filtered logvariance based feature extraction (!! Keep this as default !!); =2: bandpower log variance (Not recommended) 

VA_TRANS.c.tt.folds.outerFoldNumber = 6;      % number of final test folds
VA_TRANS.c.tt.folds.innerFoldNumber = 5;      % number of training validation folds in each training fold



%% Band basis-setup

    % VA_TRANS.c.prep.EEG.filt.bandPass.band_pass_dB = 1;
    VA_TRANS.c.prep.EEG.filt.bandPass.band_pass_dB = 0.2;
    VA_TRANS.c.prep.EEG.filt.bandPass.band_stop_dB = 60;

    % Band setup:

    % BandSetID 1
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,1).low1 = 0.01;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,1).low2 = 0.5;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,1).high1 = 4;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,1).high2 = 8;

    % BandSetID 2
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,2).low1 = 2;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,2).low2 = 4;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,2).high1 = 8;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,2).high2 = 14;
    
    % BandSetID 3
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,3).low1 = 4;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,3).low2 = 8;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,3).high1 = 12;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,3).high2 = 18;

    % BandSetID 4
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,4).low1 = 6;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,4).low2 = 12;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,4).high1 = 18;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,4).high2 = 26;

    % BandSetID 5
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,5).low1 = 12;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,5).low2 = 18;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,5).high1 = 28;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,5).high2 = 36;

    % BandSetID 6;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,6).low1 = 22;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,6).low2 = 28;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,6).high1 = 40;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,6).high2 = 48;
    
    % ____________

    % BandSetID 11
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,11).low1 = 0.01;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,11).low2 = 0.5;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,11).high1 = 2;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,11).high2 = 6;

    % BandSetID 12
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,12).low1 = 0.5;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,12).low2 = 2;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,12).high1 = 4;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,12).high2 = 8;
    
    % ____________

    % BandSetID 24
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,24).low1 = 6;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,24).low2 = 12;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,24).high1 = 28;
    VA_TRANS.c.prep.EEG.filt.bandPass.band(1,24).high2 = 40;
    
    % ____________

    % % % BandSetID 91
    % % VA_TRANS.c.prep.EEG.filt.bandPass.band(1,91).low1 = 0.01;
    % % VA_TRANS.c.prep.EEG.filt.bandPass.band(1,91).low2 = 2;
    % % VA_TRANS.c.prep.EEG.filt.bandPass.band(1,91).high1 = 2;
    % % VA_TRANS.c.prep.EEG.filt.bandPass.band(1,91).high2 = 6;
    
    % ____________

% %     % BandSetID 31
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,31).low1 = 0.5;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,31).low2 = 4;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,31).high1 = 10;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,31).high2 = 16;
% % 
% %     % BandSetID 32
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,32).low1 = 4;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,32).low2 = 10;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,32).high1 = 16;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,32).high2 = 22;
% % 
% %     % BandSetID 33
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,33).low1 = 10;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,33).low2 = 16;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,33).high1 = 22;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,33).high2 = 28;
% % 
% %     % BandSetID 34
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,34).low1 = 16;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,34).low2 = 22;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,34).high1 = 28;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,34).high2 = 34;
% % 
% %     % BandSetID 35
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,35).low1 = 22;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,35).low2 = 28;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,35).high1 = 34;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,35).high2 = 40;
% % 
% %     % BandSetID 36
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,36).low1 = 28;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,36).low2 = 34;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,36).high1 = 40;
% %     VA_TRANS.c.prep.EEG.filt.bandPass.band(1,36).high2 = 46;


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
        tmp_imp = load([VA_TRANS.f.workDir, filesep, 'tmp_Z1_stored.mat']);   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
        F1_TRANS = tmp_imp.TM_store.F1_TRANS;
        
        VA_TRANS.set.w.switch.tr.allValid = F1_TRANS.set.w.switch.tr.allValid;
        VA_TRANS.c.SW.DA_calc_basic1_balanced2 = F1_TRANS.c.SW.DA_calc_basic1_balanced2;
        VA_TRANS.c.SW.store_classLabels_used = F1_TRANS.c.SW.store_classLabels_used;
        VA_TRANS.c.eval.permut_number = F1_TRANS.c.eval.permut_number;
        VA_TRANS.c.eval.permut_number_min = F1_TRANS.c.eval.permut_number_min;
        VA_TRANS.f.chanlocs_filename = F1_TRANS.f.chanlocs_filename;
        VA_TRANS.c.classSetup.band.usedIDs = F1_TRANS.c.classSetup.band.usedIDs;
        VA_TRANS.c.prep.EEG.rec.sr = F1_TRANS.c.prep.EEG.rec.sr;
        VA_TRANS.c.prep.EEG.downsamp.sr = F1_TRANS.c.prep.EEG.downsamp.sr;
        VA_TRANS.c.prep.EEG.import.chNumber = F1_TRANS.c.prep.EEG.import.chNumber;
        VA_TRANS.c.prep.EEG.import.trigCh = F1_TRANS.c.prep.EEG.import.trigCh;
        VA_TRANS.c.prep.EEG.import.chIDs = F1_TRANS.c.prep.EEG.import.chIDs;
        VA_TRANS.c.prep.EEG.rec.ch.name = F1_TRANS.c.prep.EEG.rec.ch.name;
        VA_TRANS.c.prep.EEG.used.ch.name = F1_TRANS.c.prep.EEG.used.ch.name;
        VA_TRANS.c.prep.EEG.dummy.ch.name = F1_TRANS.c.prep.EEG.dummy.ch.name;
        VA_TRANS.c.prep.trial.trig_PRE_ms = F1_TRANS.c.prep.trial.trig_PRE_ms;
        VA_TRANS.c.prep.trial.trig_PST_ms = F1_TRANS.c.prep.trial.trig_PST_ms;
        VA_TRANS.c.prep.trial.eval.smoothDistance_ms = F1_TRANS.c.prep.trial.eval.smoothDistance_ms;
        VA_TRANS.c.prep.trial.eval.ref_interval_ms = F1_TRANS.c.prep.trial.eval.ref_interval_ms;
        VA_TRANS.c.prep.trial.eval.task_interval_ms = F1_TRANS.c.prep.trial.eval.task_interval_ms;
        VA_TRANS.c.prep.EEG.filt.refFilt.usedMethod.non0_CAR1_Laplace2 = F1_TRANS.c.prep.EEG.filt.refFilt.usedMethod.non0_CAR1_Laplace2;
        VA_TRANS.c.tt.folds.outerFoldNumber = F1_TRANS.c.tt.folds.outerFoldNumber;
        VA_TRANS.c.tt.folds.innerFoldNumber = F1_TRANS.c.tt.folds.innerFoldNumber;
    catch
    end
    cd(tmp_dir)
    clearvars tmp_dir tmp_imp F1_TRANS


%% Cloud overrides: EEG import from metadata.json (Neubiq container)
% Sampling rate and channel montage come from the uploaded metadata.json
% (saved per task by FBCSP__TM as Work/tmp_EEG_config.mat).
% Montage names are defined in FBCSP_montage_config.m.

if FBCSP_isCloud()
    tmp_cfgFile = fullfile(VA_TRANS.f.workDir, 'tmp_EEG_config.mat');
    if ~isfile(tmp_cfgFile)
      error('Cloud mode: %s not found (it is written by FBCSP__TM for each task).', tmp_cfgFile);
    end
    tmp_cfg = load(tmp_cfgFile);
    tmp_m = FBCSP_montage_config(tmp_cfg.EEGConfig);
    fprintf('Cloud EEG import: montage %s, %d Hz\n', tmp_m.name, tmp_cfg.EEGConfig.Frequency);

    VA_TRANS.c.prep.EEG.rec.sr = tmp_cfg.EEGConfig.Frequency;
    VA_TRANS.c.prep.EEG.downsamp.sr = tmp_cfg.EEGConfig.Frequency;    % downsampling off (as in Neubiq)

    VA_TRANS.c.prep.EEG.import.chNumber = tmp_m.chNumber;
    VA_TRANS.c.prep.EEG.import.trigCh = tmp_m.trigCh;
    VA_TRANS.c.prep.EEG.import.chIDs = tmp_m.chIDs;
    VA_TRANS.c.prep.EEG.rec.ch.name = tmp_m.recNames;
    VA_TRANS.c.prep.EEG.used.ch.name = tmp_m.usedNames;
    VA_TRANS.c.prep.EEG.dummy.ch.name = tmp_m.dummyNames;

    % Trial timing, chosen by "TrialTiming" in metadata.json:
    %   "Neubiq" (default, also when missing): -3000..+7000 ms, task window 400..7000 ms
    %   "NeuroShine": keep the NeuroShine values set above in "Normal Timing Setup"
    %                 (-3000..+4000 ms, task window 400..4000 ms)
    if isfield(tmp_cfg.EEGConfig, 'TrialTiming') && ~isempty(tmp_cfg.EEGConfig.TrialTiming)
      tmp_timing = upper(strtrim(char(tmp_cfg.EEGConfig.TrialTiming)));
    else
      tmp_timing = 'NEUBIQ';
    end
    switch tmp_timing
      case 'NEUBIQ'
        VA_TRANS.c.prep.trial.trig_PRE_ms = -3000;
        VA_TRANS.c.prep.trial.trig_PST_ms = 7000;
        VA_TRANS.c.prep.trial.eval.smoothDistance_ms = 100;
        VA_TRANS.c.prep.trial.eval.ref_interval_ms = [-1000, 0];
        VA_TRANS.c.prep.trial.eval.task_interval_ms = [400, 7000];
      case 'NEUROSHINE'
        % values from the Normal Timing Setup section above are kept
      otherwise
        error('Unknown TrialTiming "%s" in metadata.json (use "Neubiq" or "NeuroShine").', tmp_timing);
    end
    fprintf('Cloud trial timing: %s (%d..%d ms)\n', tmp_timing, ...
        VA_TRANS.c.prep.trial.trig_PRE_ms, VA_TRANS.c.prep.trial.trig_PST_ms);

    % Cloud build has no Simulink: only bandpass (bandpass_singleBand.m), no CAR
    VA_TRANS.c.prep.EEG.filt.refFilt.usedMethod.non0_CAR1_Laplace2 = 0;
    VA_TRANS.c.prep.EEG.filt.bandFilt.usedFeature_bandpass1_bandpower2 = 1;

    clearvars tmp_cfgFile tmp_cfg tmp_m tmp_timing
end


%% Function
% T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s and wm_taskID based config modification

function VA_TRANS = config_modification(STACK,V1_TRANS, VA_TRANS)
  if isempty(V1_TRANS)
    for tmp_wm = 1 : size(STACK.varNameList,1)
     if strcmp(STACK.varNameList{tmp_wm,1},'V1_TRANS')
       V1_TRANS = STACK.var{1,tmp_wm};
     end
    end
  end
  wm_taskID = V1_TRANS.wm_taskID;
  
  if isfield(V1_TRANS,'T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s') % for code: without band set option
    VA_TRANS.T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s = V1_TRANS.T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s;
    VA_TRANS.wm_T1TATM_taskID = wm_taskID;
    wm = VA_TRANS.T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s(wm_taskID,1);
  end
  if isfield(V1_TRANS,'T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s_BandSetID') % for code: without band set option
    VA_TRANS.T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s_BandSetID = V1_TRANS.T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s_BandSetID;
    VA_TRANS.wm_T1TATM_taskID = wm_taskID;
    wm = VA_TRANS.T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s_BandSetID(wm_taskID,1);
  end
  
  if exist('wm','var')
    if wm < 100
      wm12 = wm - (fix(wm/100)*100);
    else
      wm12 = fix(wm/10);
    end
    if (wm12 == 11) || (wm12 == 12)
      VA_TRANS.c.prep.EEG.rec.ch.name = {'FP1';'FP2';'F3';'FZ';'F4';'T7';'C3';'CZ';'C4';'T8';'P3';'PZ';'P4';'PO7';'PO8';'OZ'};
      VA_TRANS.c.prep.EEG.used.ch.name = VA_TRANS.c.prep.EEG.rec.ch.name;       % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
      VA_TRANS.c.prep.EEG.dummy.ch.name = '';    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
    elseif (wm12 == 91) || (wm12 == 92)
      VA_TRANS.c.prep.EEG.rec.ch.name = {'FP1';'FP2';'F3';'FZ';'F4';'T7';'C3';'CZ';'C4';'T8';'P3';'PZ';'P4';'PO7';'PO8';'OZ'};
      VA_TRANS.c.prep.EEG.used.ch.name = {'F3';'FZ';'F4';'C3';'CZ';'C4';'P3';'PZ';'P4'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
      VA_TRANS.c.prep.EEG.dummy.ch.name = {'FP1';'FP2';'T7';'T8';'PO7';'PO8';'OZ'};    % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
    else
      BREAK_THE_CODE_HERE_WITH_ERROR
    end
  end
  
  if exist('wm','var')
    if wm > 99   % for code: with band set selection
      wm3 = mod(wm,10);
      VA_TRANS.c.classSetup.band.usedIDs = V1_TRANS.T1_mixed_result_table__BandSets(wm3,:); 
    end
  end
  
end


%% Comments









