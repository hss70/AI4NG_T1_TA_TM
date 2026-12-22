% Config file for
% Filter-bank common spatial patterns (FBCSP) framework

% Input structures

% Output structures

% REQUIRESTMENT: Matlab
% Copyright(c)2026 Attila Korik, https://researchportal.bath.ac.uk/en/persons/attila-korik


%% VA Setup (A2 FBCSP) parfor setup

% % % %     TM.parfor.perm.location = 'local';
% % % %     % TM.parfor.perm.location = 'HPCServerProfile1';
% % % %     TM.parfor.perm.number_basis = 0;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% % % %     % TM.parfor.perm.number_basis = 4;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% % % %     % TM.parfor.perm.number_basis = 8;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% % % %     % TM.parfor.perm.number_basis = 101;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% % % %     TM.parfor.perm.reOpenIfOpen = 0;     % =1:close and open with TM.parfor.perm.number at start, =0:keep open with the same workers if open 
% % % %     TM.parfor.perm.closeAtEnd = 0;       % =1:close parpool after run, =0:keep open parpool after run 
% % % % 
% % % %     TM.parfor.core.location = 'local';
% % % %     % TM.parfor.core.location = 'HPCServerProfile1';
% % % %     % TM.parfor.core.number_basis = 0;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% % % %     % TM.parfor.core.number_basis = 4;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% % % %     % TM.parfor.core.number_basis = 5;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% % % %     TM.parfor.core.number_basis = 6;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% % % %     % TM.parfor.core.number_basis = 101;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% % % %     TM.parfor.core.reOpenIfOpen = 0;     % =1:close and open with TM.parfor.core.number at start, =0:keep open with the same workers if open 
% % % %     TM.parfor.core.closeAtEnd = 0;       % =1:close parpool after run, =0:keep open parpool after run 
% % % % 
% % % %     if TM.parfor.perm.number_basis == 0
% % % %         TM.parfor.perm.parforUsed = 0;       % =0:parfor NOT used, =1:parfor, =2:parfor_with_parDir (will initialized and used during code execution)  % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % % %     else
% % % %         TM.parfor.perm.parforUsed = 1;       % =0:parfor NOT used, =1:parfor, =2:parfor_with_parDir (will initialized and used during code execution)  % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % % %     end
% % % %     if TM.parfor.core.number_basis == 0
% % % %         TM.parfor.core.parforUsed = 0;       % =0:parfor NOT used, =1:parfor (will initialized and used during code execution)   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % % %     else
% % % %         TM.parfor.core.parforUsed = 1;       % =0:parfor NOT used, =1:parfor (will initialized and used during code execution)   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % % %     end        

% %     TM.parfor.xxxx.location = 'local';
% %     % TM.parfor.xxxx.location = 'HPCServerProfile1';
% %     TM.parfor.xxxx.reOpenIfOpen = 0;     % =1:close and open with TM.parfor.perm.number at start, =0:keep open with the same workers if open 
% %     TM.parfor.xxxx.closeAtEnd = 0;       % =1:close parpool after run, =0:keep open parpool after run 
% % 
% %     % TM.parfor.core.number_basis = 0;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% %     % TM.parfor.core.number_basis = 4;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% %     % TM.parfor.core.number_basis = 5;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% %     TM.parfor.core.number_basis = 6;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% %     % TM.parfor.core.number_basis = 101;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% % 
% %     TM.parfor.perm.number_basis = 0;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% %     % TM.parfor.perm.number_basis = 4;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% %     % TM.parfor.perm.number_basis = 8;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% %     % TM.parfor.perm.number_basis = 101;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
% % 
% %     % Plus (!!! no need change this as it setup parameters based on previously configured values !!!):
% %         TM.parfor.perm.location = TM.parfor.xxxx.location;
% %         TM.parfor.perm.reOpenIfOpen = TM.parfor.xxxx.reOpenIfOpen;
% %         TM.parfor.perm.closeAtEnd = TM.parfor.xxxx.closeAtEnd;
% %         TM.parfor.core.location = TM.parfor.xxxx.location;
% %         TM.parfor.core.reOpenIfOpen = TM.parfor.xxxx.reOpenIfOpen;
% %         TM.parfor.core.closeAtEnd = TM.parfor.xxxx.closeAtEnd;
% %         if TM.parfor.core.number_basis == 0
% %             TM.parfor.core.parforUsed = 0;       % =0:parfor NOT used, =1:parfor (will initialized and used during code execution)   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% %         else
% %             TM.parfor.core.parforUsed = 1;       % =0:parfor NOT used, =1:parfor (will initialized and used during code execution)   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% %         end
% %         if TM.parfor.perm.number_basis == 0
% %             TM.parfor.perm.parforUsed = 0;       % =0:parfor NOT used, =1:parfor, =2:parfor_with_parDir (will initialized and used during code execution)  % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% %         else
% %             TM.parfor.perm.parforUsed = 1;       % =0:parfor NOT used, =1:parfor, =2:parfor_with_parDir (will initialized and used during code execution)  % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% %         end

    TM.parfor.xxxx.location = 'local';
    % TM.parfor.xxxx.location = 'HPCServerProfile1';
    TM.parfor.xxxx.reOpenIfOpen = 0;     % =1:close and open with TM.parfor.perm.number at start, =0:keep open with the same workers if open 
    TM.parfor.xxxx.closeAtEnd = 0;       % =1:close parpool after run, =0:keep open parpool after run 
    % 
    % TM.parfor.xxxx.nCores = 0;       % number of CPU cores for parfor (core or perm) option, =0:execution without parfor; >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
    % TM.parfor.xxxx.nCores = 4;       % number of CPU cores for parfor (core or perm) option, =0:execution without parfor; >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
    TM.parfor.xxxx.nCores = 6;       % number of CPU cores for parfor (core or perm) option, =0:execution without parfor; >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
    % TM.parfor.xxxx.nCores = 7;       % number of CPU cores for parfor (core or perm) option, =0:execution without parfor; >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
    % TM.parfor.xxxx.nCores = 101;       % number of CPU cores for parfor (core or perm) option, =0:execution without parfor; >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
    % 
    TM.parfor.xxxx.mode_core1_perm2 = 1;     % =1:CPU cores will be used for core loops (without permutations), =2:CPU cores will be used for parallelize permutations 
    % TM.parfor.xxxx.mode_core1_perm2 = 2;     % =1:CPU cores will be used for core loops (without permutations), =2:CPU cores will be used for parallelize permutations 
    
    % Plus (!!! no need change this as it setup parameters based on previously configured values !!!):
        TM.parfor.perm.location = TM.parfor.xxxx.location;
        TM.parfor.perm.reOpenIfOpen = TM.parfor.xxxx.reOpenIfOpen;
        TM.parfor.perm.closeAtEnd = TM.parfor.xxxx.closeAtEnd;
        TM.parfor.core.location = TM.parfor.xxxx.location;
        TM.parfor.core.reOpenIfOpen = TM.parfor.xxxx.reOpenIfOpen;
        TM.parfor.core.closeAtEnd = TM.parfor.xxxx.closeAtEnd;
        % 
        if TM.parfor.xxxx.nCores == 0
            TM.parfor.core.parforUsed = 0;       % =0:parfor NOT used, =1:parfor (will initialized and used during code execution)   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
            TM.parfor.core.number_basis = 0;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
            % 
            TM.parfor.perm.parforUsed = 0;       % =0:parfor NOT used, =1:parfor, =2:parfor_with_parDir (will initialized and used during code execution)  % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
            TM.parfor.perm.number_basis = 0;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
        else
          if TM.parfor.xxxx.mode_core1_perm2 == 1
            TM.parfor.core.parforUsed = 1;       % =0:parfor NOT used, =1:parfor (will initialized and used during code execution)   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
            TM.parfor.core.number_basis = TM.parfor.xxxx.nCores;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
            % 
            TM.parfor.perm.parforUsed = 0;       % =0:parfor NOT used, =1:parfor, =2:parfor_with_parDir (will initialized and used during code execution)  % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
            TM.parfor.perm.number_basis = 0;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
          elseif TM.parfor.xxxx.mode_core1_perm2 == 2
            TM.parfor.core.parforUsed = 0;       % =0:parfor NOT used, =1:parfor (will initialized and used during code execution)   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
            TM.parfor.core.number_basis = 0;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
            % 
            TM.parfor.perm.parforUsed = 1;       % =0:parfor NOT used, =1:parfor, =2:parfor_with_parDir (will initialized and used during code execution)  % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
            TM.parfor.perm.number_basis = TM.parfor.xxxx.nCores;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
          end
        end


%% VA Setup (A2 FBCSP) Common setup

% TM.commonParam.c.eval.SW.eval_used = 1;      % =1: evaluation run by taskManager after trainTest % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
TM.commonParam.c.eval.SW.taskFigPrep_used = 0;      % =1: taskFigure preparation run by taskManager after trainTest % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
TM.commonParam.c.eval.SW.DA_eval_used = 1;      % =1: DA_eval run by taskManager after trainTest done for all tasks % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% TM.commonParam.c.eval.SW.topoplot.CSP_MI.plotted_rest1_task2 = [1,2,0];      % 0: difference of task and rest : abs(task-rest) % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
TM.commonParam.c.eval.SW.topoplot.CSP_MI.plotted_rest1_task2 = [1,2];      % 0: difference of task and rest : abs(task-rest) % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% TM.commonParam.c.eval.SW.topoplot.CSP_MI.plotted_rest1_task2 = 2;      % 0: difference of task and rest : abs(task-rest) % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 

%% VA Setup (A2 FBCSP) Task-related Setup (!!!!!! SETUP without GUI !!!!!!)

wm_taskID = 1;  % A01 (width1s) validTr MI-feat4
TM.taskParam{wm_taskID,1}.c.tt.cf.p.use_multiClass_cf_onlyIf_numberOfClassesMoreThanTwo = 1;   % =1:use multi-class classification only if number of classes more than 2, =0:use multi-class method for any number of classes (if number of classes 2 than 2-class classification runs 2 times and use multi-class selection method using both results)
% TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = 2000;     % classification steps in ms (steps of classifier window in looped calculation across the used trial interval)
TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = 1000;    % classifier window size in ms
    TM = config_modification(VA_TRANS, TM,wm_taskID);   % !!!!! T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s and wm_taskID based config modification !!!!!
% TM.taskParam{wm_taskID,1}.c.tt.cf.p.winStep.ms = 200;    % classifier window step in ms
% TM.taskParam{wm_taskID,1}.c.tt.cf.p.winStep.ms = 60;    % classifier window step in ms
TM.taskParam{wm_taskID,1}.c.tt.cf.p.winStep.ms = 40;    % classifier window step in ms
% TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.CSP.selectedFilterPairNumber = [1]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!   % parameter options: number of selected spatial filter pairs (e.g., 2pairs/class)
% TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.CSP.selectedFilterPairNumber = [2]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!   % parameter options: number of selected spatial filter pairs (e.g., 2pairs/class)
TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.CSP.selectedFilterPairNumber = [3]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!   % parameter options: number of selected spatial filter pairs (e.g., 2pairs/class)
TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.quantization_level = [3];          % parameter options: number of the quantization levels used for mutual info code
% TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [2]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code
TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [4]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code
% % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [6]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code
TM.taskParam{wm_taskID,1}.c.tt.cf.p.CF.method.toolbox = 'RCSPToolbox';      % info: LDA_train
% TM.taskParam{wm_taskID,1}.c.tt.cf.p.CF.method.trainMethod = 'LDA';         % LDA training method setup (LDA, RLDA)
TM.taskParam{wm_taskID,1}.c.tt.cf.p.CF.method.trainMethod = 'RLDA';         % LDA training method setup (LDA, RLDA)

TM.taskParam{wm_taskID,1}.c.eval.SW.plot_shaded_DA = 1;  % !!!! THIS LINE NEED FOR EXECUTION, HOWEVER, PROBABLY WITHOUT MEANINGFUL EFFECT !!!! 
% 
% % % % TM.taskParam{wm_taskID,1}.c.eval.SW.plot_shaded_DA = 1;
% % % % TM.taskParam{wm_taskID,1}.c.eval.SW.plot_paramEval = 0;
% % % % TM.taskParam{wm_taskID,1}.c.eval.SW.plot_freqEval_v1 = 0;
% % % % TM.taskParam{wm_taskID,1}.c.eval.SW.plot_freqEval_v2 = 0;
% % % % TM.taskParam{wm_taskID,1}.c.eval.SW.plot_freqEval_v3 = 0;
% % % % % TM.taskParam{wm_taskID,1}.c.eval.SW.plot_topoplot_CSPMI = 1;
% % % % % TM.taskParam{wm_taskID,1}.c.eval.SW.plot_freqEval_v4 = 1;
% % % % TM.taskParam{wm_taskID,1}.c.eval.SW.plot_topoplot_CSPMI = 0;
% % % % TM.taskParam{wm_taskID,1}.c.eval.SW.plot_freqEval_v4 = 0;
% % % % % % c.eval.SW.plot_topoplot_ERP = 0;
    

wm_taskID = 2;  % A02 (width1s) validTr MI-feat6
TM.taskParam{wm_taskID,1}.c.tt.cf = TM.taskParam{wm_taskID-1,1}.c.tt.cf;
TM.taskParam{wm_taskID,1}.c.eval.SW = TM.taskParam{wm_taskID-1,1}.c.eval.SW;
% TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = 1000;    % classifier window size in ms
% TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [3]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code
TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [6]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code
% % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [10]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code

wm_taskID = 3;  % A03 (width1s) validTr MI-feat8
TM.taskParam{wm_taskID,1}.c.tt.cf = TM.taskParam{wm_taskID-1,1}.c.tt.cf;
TM.taskParam{wm_taskID,1}.c.eval.SW = TM.taskParam{wm_taskID-1,1}.c.eval.SW;
% TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = 1000;    % classifier window size in ms
% TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [4]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code
TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [8]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code
% % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [14]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code

wm_taskID = 4;  % A04 (width1s) validTr MI-feat10
TM.taskParam{wm_taskID,1}.c.tt.cf = TM.taskParam{wm_taskID-1,1}.c.tt.cf;
TM.taskParam{wm_taskID,1}.c.eval.SW = TM.taskParam{wm_taskID-1,1}.c.eval.SW;
% TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = 1000;    % classifier window size in ms
% TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [6]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code
TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [10]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code
% % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [18]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code

% % % % % wm_taskID = 5;  % A04 (width1s) validTr MI-feat12
% % % % % TM.taskParam{wm_taskID,1}.c.tt.cf = TM.taskParam{wm_taskID-1,1}.c.tt.cf;
% % % % % TM.taskParam{wm_taskID,1}.c.eval.SW = TM.taskParam{wm_taskID-1,1}.c.eval.SW;
% % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = 1000;    % classifier window size in ms
% % % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [12]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code
% % % % % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [18]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code
% % % % % 
% % % % % wm_taskID = 6;  % A04 (width1s) validTr MI-feat14
% % % % % TM.taskParam{wm_taskID,1}.c.tt.cf = TM.taskParam{wm_taskID-1,1}.c.tt.cf;
% % % % % TM.taskParam{wm_taskID,1}.c.eval.SW = TM.taskParam{wm_taskID-1,1}.c.eval.SW;
% % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = 1000;    % classifier window size in ms
% % % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [14]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code
% % % % % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [18]; % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!!       % parameter options: output feature number of the MI (mutual info) code
% % % % 
% % % % % % wm_taskID = 5;  % A05 (width2s) validTr MI-feat4
% % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf = TM.taskParam{wm_taskID-1,1}.c.tt.cf;
% % % % % % TM.taskParam{wm_taskID,1}.c.eval.SW = TM.taskParam{wm_taskID-1,1}.c.eval.SW;
% % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = 2000;    % classifier window size in ms
% % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [4];       % parameter options: output feature number of the MI (mutual info) code
% % % % % % 
% % % % % % wm_taskID = 6;  % A06 (width2s) validTr MI-feat6
% % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf = TM.taskParam{wm_taskID-1,1}.c.tt.cf;
% % % % % % TM.taskParam{wm_taskID,1}.c.eval.SW = TM.taskParam{wm_taskID-1,1}.c.eval.SW;
% % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = 2000;    % classifier window size in ms
% % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [6];       % parameter options: output feature number of the MI (mutual info) code
% % % % % % 
% % % % % % wm_taskID = 7;  % A07 (width2s) validTr MI-feat8
% % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf = TM.taskParam{wm_taskID-1,1}.c.tt.cf;
% % % % % % TM.taskParam{wm_taskID,1}.c.eval.SW = TM.taskParam{wm_taskID-1,1}.c.eval.SW;
% % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = 2000;    % classifier window size in ms
% % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [8];       % parameter options: output feature number of the MI (mutual info) code
% % % % % % 
% % % % % % wm_taskID = 8;  % A08 (width2s) validTr MI-feat10
% % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf = TM.taskParam{wm_taskID-1,1}.c.tt.cf;
% % % % % % TM.taskParam{wm_taskID,1}.c.eval.SW = TM.taskParam{wm_taskID-1,1}.c.eval.SW;
% % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = 2000;    % classifier window size in ms
% % % % % % TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = [10];       % parameter options: output feature number of the MI (mutual info) code


%% VA Setup (A2 FBCSP) Task-related Setup (!!!!!! SETUP with GUI !!!!!!)
% Rewriting values with stored by frame in 'tmp_Z1_stored.mat'

% % % %     tmp_dir = pwd;
% % % %     try
% % % %         % cd ..; cd ..; cd ..; load('tmp_Z1_stored.mat');
% % % %         % load([V1_TRANS.f.HomeDir, filesep, 'Work', filesep, 'tmp_Z1_stored.mat']);   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % % %         tmp_imp = load([VA_TRANS.f.workDir, filesep, 'tmp_Z1_stored.mat']);   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % % %         % F1_TRANS = tmp_imp.TM_store.F1_TRANS;
% % % %         % z1_wm1 = tmp_imp.TM_store.z1_wm1;
% % % %         % z1_wm2 = tmp_imp.TM_store.z1_wm2;
% % % %         z1_wm3 = tmp_imp.TM_store.z1_wm3;
% % % % 
% % % %         % F1_TRANS.w_TT.c.T1_sets.band = {{1:4}, {2:5}, {3:6}};
% % % %         % F1_TRANS.w_TT.c.T1_sets.ch = {{'FP1';'FP2';'F3';'FZ';'F4';'T7';'C3';'CZ';'C4';'T8';'P3';'PZ';'P4';'PO7';'PO8';'OZ'}, {'F3';'FZ';'F4';'C3';'CZ';'C4';'P3';'PZ';'P4'}};
% % % %         % F1_TRANS.w_TT.c.T1_sets.cfWin = {1, 2};
% % % %         % % % % for wm_taskID = 1 : size(TM.taskParam,1)
% % % %         % % % %   TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = tmp_imp.TM_store.F1_TRANS.w_TT.c.T1_sets.cfWin{1, z1_wm3} *1000;      % *1000 convert sec to ms 
% % % %         % % % % end
% % % %         xxx__cfWin = tmp_imp.TM_store.F1_TRANS.w_TT.c.T1_sets.cfWin{1, z1_wm3} *1000;      % *1000 convert sec to ms 
% % % %     catch
% % % %     end
% % % %     cd(tmp_dir)
% % % %     clearvars tmp_dir tmp_imp z1_wm3
    tmp_dir = pwd;
    try
        % cd ..; cd ..; cd ..; load('tmp_Z1_stored.mat');
        % load([V1_TRANS.f.HomeDir, filesep, 'Work', filesep, 'tmp_Z1_stored.mat']);   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
        tmp_imp = load([VA_TRANS.f.workDir, filesep, 'tmp_Z1_stored.mat']);   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
        F1_TRANS = tmp_imp.TM_store.F1_TRANS;
        
        TM.parfor.xxxx.location = F1_TRANS.TM.parfor.xxxx.location;
        TM.parfor.xxxx.reOpenIfOpen = F1_TRANS.TM.parfor.xxxx.reOpenIfOpen;
        TM.parfor.xxxx.closeAtEnd = F1_TRANS.TM.parfor.xxxx.closeAtEnd;
        % 
        TM.parfor.xxxx.nCores = F1_TRANS.TM.parfor.xxxx.nCores;
        TM.parfor.xxxx.mode_core1_perm2 = F1_TRANS.TM.parfor.xxxx.mode_core1_perm2;
        if TM.parfor.xxxx.nCores == 0
            TM.parfor.core.parforUsed = 0;       % =0:parfor NOT used, =1:parfor (will initialized and used during code execution)   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
            TM.parfor.core.number_basis = 0;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
            % 
            TM.parfor.perm.parforUsed = 0;       % =0:parfor NOT used, =1:parfor, =2:parfor_with_parDir (will initialized and used during code execution)  % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
            TM.parfor.perm.number_basis = 0;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
        else
          if TM.parfor.xxxx.mode_core1_perm2 == 1
            TM.parfor.core.parforUsed = 1;       % =0:parfor NOT used, =1:parfor (will initialized and used during code execution)   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
            TM.parfor.core.number_basis = TM.parfor.xxxx.nCores;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
            % 
            TM.parfor.perm.parforUsed = 0;       % =0:parfor NOT used, =1:parfor, =2:parfor_with_parDir (will initialized and used during code execution)  % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
            TM.parfor.perm.number_basis = 0;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
          elseif TM.parfor.xxxx.mode_core1_perm2 == 2
            TM.parfor.core.parforUsed = 0;       % =0:parfor NOT used, =1:parfor (will initialized and used during code execution)   % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
            TM.parfor.core.number_basis = 0;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
            % 
            TM.parfor.perm.parforUsed = 1;       % =0:parfor NOT used, =1:parfor, =2:parfor_with_parDir (will initialized and used during code execution)  % !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
            TM.parfor.perm.number_basis = TM.parfor.xxxx.nCores;    % >0:number of parfor cores, =-1:number of used cores will equal:(size(autorun.tt.used.subjects,2) * size(autorun.tt.used.sessions,2) * c.tt.folds.outerFoldNumber) 
          end
        end
        % for tmp_wm1 = 1 : size(TM.taskParam,1)
        %     TM.taskParam{tmp_wm1,1}.c.tt.cf.p.winSize.ms = F1_TRANS.c.tt.cf.p.winSize.ms(1, tmp_wm1);
        %     TM.taskParam{tmp_wm1,1}.c.tt.cf.p_options.CSP.selectedFilterPairNumber = F1_TRANS.c.tt.cf.p_options.CSP.selectedFilterPairNumber(1, tmp_wm1);
        %     TM.taskParam{tmp_wm1,1}.c.tt.cf.p_options.MI.quantization_level = F1_TRANS.c.tt.cf.p_options.MI.quantization_level(1, tmp_wm1);
        %     TM.taskParam{tmp_wm1,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = F1_TRANS.c.tt.cf.p_options.MI.out_featureNumberPerClass(1, tmp_wm1);
        % end

        % !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! 
        % !!!! correction for if more field filled in non-GUI part than for GUI !!!! 
        % !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! 
        try
          tmp_TM = TM;
          TM = rmfield(TM,'taskParam');
          for wm_taskID = 1 : size(F1_TRANS.c.tt.cf.p_options.MI.out_featureNumberPerClass,2)
            TM.taskParam{wm_taskID,1} = tmp_TM.taskParam{wm_taskID,1};
          end
          clearvars tmp_TM
        catch
        end
        % !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! 
        % !!!!!!!!!!!!!!!!!!!!!!!!!!!!! correction end !!!!!!!!!!!!!!!!!!!!!!!!!!!!! 
        % !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! 
        for wm_taskID = 1 : size(F1_TRANS.c.tt.cf.p_options.MI.out_featureNumberPerClass,2)
            % % if wm_taskID > 1
            % %   TM.taskParam{wm_taskID,1}.c.tt.cf = TM.taskParam{wm_taskID-1,1}.c.tt.cf;
            % %   TM.taskParam{wm_taskID,1}.c.eval.SW = TM.taskParam{wm_taskID-1,1}.c.eval.SW;
            % % end
            if wm_taskID == 1
                TM.taskParam{wm_taskID,1}.c.tt.cf.p.use_multiClass_cf_onlyIf_numberOfClassesMoreThanTwo = 1;   % =1:use multi-class classification only if number of classes more than 2, =0:use multi-class method for any number of classes (if number of classes 2 than 2-class classification runs 2 times and use multi-class selection method using both results)
                TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = 'xxxx';    % !!!!!!!! WILL BE SETUP IN THIS CODE BASED ON STORED GUI SETUP !!!!!!!! % classifier window size in ms (steps of classifier window in looped calculation across the used trial interval)  
                    TM = config_modification(VA_TRANS, TM,wm_taskID);   % !!!!! T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s and wm_taskID based config modification !!!!!
                TM.taskParam{wm_taskID,1}.c.tt.cf.p.winStep.ms = 'xxxx';    % !!!!!!!! WILL BE SETUP IN THIS CODE BASED ON STORED GUI SETUP !!!!!!!! % classifier window step in ms
                TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.CSP.selectedFilterPairNumber = 'xxxx'; % !!!!!!!! WILL BE SETUP IN THIS CODE BASED ON STORED GUI SETUP !!!!!!!! % parameter options: number of selected spatial filter pairs (e.g., 2pairs/class) 
                TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.quantization_level = 'xxxx';   % !!!!!!!! WILL BE SETUP IN THIS CODE BASED ON STORED GUI SETUP !!!!!!!! % parameter options: number of the quantization levels used for mutual info code
                TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = 'xxxx'; % !!!!!!!! WILL BE SETUP IN THIS CODE BASED ON STORED GUI SETUP !!!!!!!! % parameter options: output feature number of the MI (mutual info) code
                TM.taskParam{wm_taskID,1}.c.tt.cf.p.CF.method.toolbox = 'RCSPToolbox';      % info: LDA_train
                % TM.taskParam{wm_taskID,1}.c.tt.cf.p.CF.method.trainMethod = 'LDA';         % LDA training method setup (LDA, RLDA)
                TM.taskParam{wm_taskID,1}.c.tt.cf.p.CF.method.trainMethod = 'RLDA';         % LDA training method setup (LDA, RLDA)
                
                TM.taskParam{wm_taskID,1}.c.eval.SW.plot_shaded_DA = 1;
                TM.taskParam{wm_taskID,1}.c.eval.SW.plot_paramEval = 0;
                TM.taskParam{wm_taskID,1}.c.eval.SW.plot_freqEval_v1 = 0;
                TM.taskParam{wm_taskID,1}.c.eval.SW.plot_freqEval_v2 = 0;
                TM.taskParam{wm_taskID,1}.c.eval.SW.plot_freqEval_v3 = 0;
                % TM.taskParam{wm_taskID,1}.c.eval.SW.plot_topoplot_CSPMI = 1;
                % TM.taskParam{wm_taskID,1}.c.eval.SW.plot_freqEval_v4 = 1;
                TM.taskParam{wm_taskID,1}.c.eval.SW.plot_topoplot_CSPMI = 0;
                TM.taskParam{wm_taskID,1}.c.eval.SW.plot_freqEval_v4 = 0;
                % % c.eval.SW.plot_topoplot_ERP = 0;
                TM.taskParam{wm_taskID,1}.c.eval.SW.plot_topoplot_ERDS = 0;
            else
              TM.taskParam{wm_taskID,1}.c.tt.cf = TM.taskParam{wm_taskID-1,1}.c.tt.cf;
              TM.taskParam{wm_taskID,1}.c.eval.SW = TM.taskParam{wm_taskID-1,1}.c.eval.SW;
            end
            % 
            TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = F1_TRANS.c.tt.cf.p.winSize.ms;
% % % %             TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = F1_TRANS.c.tt.cf.p.winSize.ms(1, wm_taskID);
                TM = config_modification(VA_TRANS, TM,wm_taskID);   % !!!!! T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s and wm_taskID based config modification !!!!!
            TM.taskParam{wm_taskID,1}.c.tt.cf.p.winStep.ms = F1_TRANS.c.tt.cf.p.winStep.ms;
            TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.CSP.selectedFilterPairNumber = F1_TRANS.c.tt.cf.p_options.CSP.selectedFilterPairNumber(1, wm_taskID);
            TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.quantization_level = F1_TRANS.c.tt.cf.p_options.MI.quantization_level(1, wm_taskID);
            TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass = F1_TRANS.c.tt.cf.p_options.MI.out_featureNumberPerClass(1, wm_taskID);
        end
    catch
    end
    cd(tmp_dir)
    clearvars tmp_dir tmp_imp tmp_wm1 F1_TRANS


%% Cloud overrides (Neubiq container)

if FBCSP_isCloud()
    % Parallel pool from the container environment
    % (PARALLEL_ENABLED=0 -> no parfor; PARALLEL_WORKERS -> pool size, default 2)
    tmp_parEnabled = str2double(getenv('PARALLEL_ENABLED'));
    tmp_workers = str2double(getenv('PARALLEL_WORKERS'));
    if isnan(tmp_workers) || tmp_workers < 1
      tmp_workers = 2;
    end
    if ~isnan(tmp_parEnabled) && tmp_parEnabled == 0
      tmp_workers = 0;
    end
    TM.parfor.core.location = 'local';
    TM.parfor.core.reOpenIfOpen = 0;
    TM.parfor.core.closeAtEnd = 0;
    TM.parfor.core.parforUsed = double(tmp_workers > 0);
    TM.parfor.core.number_basis = tmp_workers;
    TM.parfor.perm.location = 'local';
    TM.parfor.perm.reOpenIfOpen = 0;
    TM.parfor.perm.closeAtEnd = 0;
    TM.parfor.perm.parforUsed = 0;
    TM.parfor.perm.number_basis = 0;

    % Small montages: fewer CSP filter pairs (from Neubiq)
    tmp_nCh = length(VA_TRANS.c.prep.EEG.rec.ch.name);
    if tmp_nCh < 4
      tmp_pairs = 1;
    elseif tmp_nCh <= 5
      tmp_pairs = 2;
    else
      tmp_pairs = 3;
    end
    % Keep only MI feature-number tasks that fit the available CSP features
    % (bands x pairs x 2); Neubiq drops the 10-feature task when there are 9 or fewer.
    tmp_nFeat = length(VA_TRANS.c.classSetup.band.usedIDs) * tmp_pairs * 2;
    tmp_keep = false(size(TM.taskParam,1),1);
    for wm_taskID = 1 : size(TM.taskParam,1)
      TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.CSP.selectedFilterPairNumber = tmp_pairs;
      tmp_keep(wm_taskID) = (wm_taskID <= 3) || ...
          (TM.taskParam{wm_taskID,1}.c.tt.cf.p_options.MI.out_featureNumberPerClass <= tmp_nFeat);
      % Heavy figures off in the container (as in Neubiq); shaded DA plot kept
      TM.taskParam{wm_taskID,1}.c.eval.SW.plot_shaded_DA = 1;
      TM.taskParam{wm_taskID,1}.c.eval.SW.plot_paramEval = 0;
      TM.taskParam{wm_taskID,1}.c.eval.SW.plot_freqEval_v1 = 0;
      TM.taskParam{wm_taskID,1}.c.eval.SW.plot_freqEval_v2 = 0;
      TM.taskParam{wm_taskID,1}.c.eval.SW.plot_freqEval_v3 = 0;
      TM.taskParam{wm_taskID,1}.c.eval.SW.plot_topoplot_CSPMI = 0;
      TM.taskParam{wm_taskID,1}.c.eval.SW.plot_freqEval_v4 = 0;
      TM.taskParam{wm_taskID,1}.c.eval.SW.plot_topoplot_ERDS = 0;
    end
    TM.taskParam = TM.taskParam(tmp_keep);
    clearvars tmp_parEnabled tmp_workers tmp_nCh tmp_pairs tmp_nFeat tmp_keep
end


%% Function
% T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s and wm_taskID based config modification

function TM = config_modification(VA_TRANS, TM,wm_taskID)
   if isfield(VA_TRANS,'T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s') % code: without band set option
    if ~isempty(VA_TRANS.T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s)
      wm = VA_TRANS.T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s(VA_TRANS.wm_T1TATM_taskID,1);
    end
   end
   if isfield(VA_TRANS,'T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s_BandSetID') % code: with band set option
    if ~isempty(VA_TRANS.T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s_BandSetID)
      wm = VA_TRANS.T1_mixed_result_table__from_ALLCh9Ch_CF1sCF2s_BandSetID(VA_TRANS.wm_T1TATM_taskID,1);
    end
   end
   
   if exist('wm','var')
    if wm < 100
      wm12 = wm - (fix(wm/100)*100);
    else
      wm12 = fix(wm/10);
    end
    if (wm12 == 11) || (wm12 == 91)
      TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = 1000;    % classifier window size in ms
    elseif (wm12 == 12) || (wm12 == 92)
      TM.taskParam{wm_taskID,1}.c.tt.cf.p.winSize.ms = 2000;    % classifier window size in ms
    else
      BREAK_THE_CODE_HERE_WITH_ERROR
    end
   end
end


%% Comments









