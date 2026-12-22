
clear; clc;

% tmp_dir = pwd; cd ..; V1_TRANS.f.homeDir = pwd; cd(tmp_dir); clearvars tmp_dir
tmp_dir = pwd; cd ..; c.f.homeDir = pwd; cd(tmp_dir); clearvars tmp_dir

%% Config

c.f.l.data.baseDir = getenv('FBCSP_DESKTOP_ROOT');
% c.f.l.data.baseDir = '<local-path>';

% c.f.l.T1_result_table.dir = '<local-path>';
c.f.l.T1_result_table.dir = getenv('FBCSP_DESKTOP_ROOT');
c.f.l.T1_result_table.fName = 'T1_mixed_result_table.mat';


%% Config plus

c.f.l.codeDir = [c.f.homeDir, filesep, 'Code'];

c.f.w.dir = [c.f.homeDir, filesep, 'Work'];

% c.f.w.codeDir = [c.f.w.dir, filesep, 'Code'];
c.f.w.dataDir = [c.f.w.dir, filesep, 'SourceData (EEG_rec)'];
% c.f.w.dataDir = [c.f.homeDir, filesep, 'SourceData (EEG_rec)'];

c.f.s.T1_result_classLabels.dir = [c.f.homeDir, filesep, 'Work', filesep, 'Results'];
c.f.s.T1_result_classLabels.fName = 'T1_mixed_result_classLabels.mat';


%% Config 2 (pre)

F1_TRANS.TT.c.f.dir.data = c.f.w.dataDir;

%% Config 2

%%%%%%%%%%%%%%%%%%%%%%%%%%
% Config: sr for FBCSP__TM
%%%%%%%%%%%%%%%%%%%%%%%%%%

% F1_TRANS.TT.c.EEG_rec_sr__for__FBCSP__cf_TT_A1_prep = 125;  % for Data3 
F1_TRANS.TT.c.EEG_rec_sr__for__FBCSP__cf_TT_A1_prep = 250;  % for Data3B+ (for data recorded from Data3B) 

%%%%%%%%%%%%%%%%%%%%%%%%%
% Config: multi FBCSP__TM
%%%%%%%%%%%%%%%%%%%%%%%%%

% !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
F1_TRANS.TT.c.T1_sets.band = {{1:4}, {2:5}, {3:6}};
F1_TRANS.TT.c.T1_sets.ch = {{'FP1';'FP2';'F3';'FZ';'F4';'T7';'C3';'CZ';'C4';'T8';'P3';'PZ';'P4';'PO7';'PO8';'OZ'}, {'F3';'FZ';'F4';'C3';'CZ';'C4';'P3';'PZ';'P4'}};
F1_TRANS.TT.c.T1_sets.cfWin = {1, 2};
% 
F1_TRANS.TT.c.T1_setNames.band = {'1-4', '2-5', '3-6'};
F1_TRANS.TT.c.T1_setNames.ch = {16, 9};
F1_TRANS.TT.c.T1_setNames.cfWin = {1, 2};
% 
% !!!!!!!!!!!!!!!! CHECK THIS !!!!!!!!!!!!!!!! 
% % F1_TRANS.TT.c.T1_sets.band = {{3:6}};
% % F1_TRANS.TT.c.T1_sets.ch = {{'FP1';'FP2';'F3';'FZ';'F4';'T7';'C3';'CZ';'C4';'T8';'P3';'PZ';'P4';'PO7';'PO8';'OZ'}};
% % F1_TRANS.TT.c.T1_sets.cfWin = {1};
% % % 
% % F1_TRANS.TT.c.T1_setNames.band = {'3-6'};
% % F1_TRANS.TT.c.T1_setNames.ch = {16};
% % F1_TRANS.TT.c.T1_setNames.cfWin = {1};

for z1_wm1 = 1 : size(F1_TRANS.TT.c.T1_sets.band,2)
  F1_TRANS.TT.c.f.subDir_part1{1,z1_wm1} = ['BSet',num2str(z1_wm1)];
end
for z1_wm1 = 1 : size(F1_TRANS.TT.c.T1_sets.ch,2)
  F1_TRANS.TT.c.f.subDir_part2{1,z1_wm1} = ['ChSet',num2str(z1_wm1)];
end
for z1_wm1 = 1 : size(F1_TRANS.TT.c.T1_sets.cfWin,2)
  F1_TRANS.TT.c.f.subDir_part3{1,z1_wm1} = ['CfWin',num2str(z1_wm1)];
end



%% Code

wm1 = c.f.w.dir; if ~isfolder(wm1), mkdir(wm1); end
% wm1 = c.f.w.codeDir; if ~isfolder(wm1), mkdir(wm1); end

% wm1 = c.f.l.codeDir;
% wm2 = c.f.w.codeDir;
% copyfile(wm1, wm2);

% mkdir for T1_mixed_result_classLabels
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
wm1 = c.f.s.T1_result_classLabels.dir; if ~isfolder(wm1), mkdir(wm1); end

% Load T1_mixed_result_table
%%%%%%%%%%%%%%%%%%%%%%%%%%%%
wm1 = [c.f.l.T1_result_table.dir, filesep, c.f.l.T1_result_table.fName];
load(wm1)

% Main Loop
%%%%%%%%%%%
clearvars T1_result_classLabels

F1_TRANS.c = c;
F1_TRANS.w_TT = F1_TRANS.TT;
for z1_taskID = 1 : size(T1_mixed_result_table,1)
  clearvars -except F1_TRANS z1_taskID
  
  % Load T1_mixed_result_table
  %%%%%%%%%%%%%%%%%%%%%%%%%%%%
  wm1 = [F1_TRANS.c.f.l.T1_result_table.dir, filesep, F1_TRANS.c.f.l.T1_result_table.fName];
  load(wm1)
  
  % fprintf(['z1_taskID: ', num2str(z1_taskID), '/', num2str(size(T1_mixed_result_table,1)),' ...\n']);
  
  % 
  %%%%%%%%%%%%%%%%%%%
  wm1 = [F1_TRANS.c.f.w.dir, filesep, 'T1']; if isfolder(wm1), rmdir(wm1, "s"); end
  wm1 = [F1_TRANS.c.f.w.dataDir]; if isfolder(wm1), rmdir(wm1, "s"); end
  
  
  
  z1_wm0 = 0;   % =0: all QA_types together  !!!!!!! this is for atf TT -> for QA probably should be involved in a loop where z1_wm0 would pick up other values

% str_sb
% ssr_code
% % % % sb
% % % % ss
% 
% BSetID_chID_cfwID
% % % % bandSet
% % % % chSet
% % % % cfWin
%   
% % % % % refPeak_ms  
% % % % % taskPeak_ms
% smooth_refPeak_ms
% smooth_taskPeak_ms
  wm1 = T1_mixed_result_table(z1_taskID, 1).BSetID_chID_cfwID;
%   F1_TRANS.z1_wm1 = fix(wm1/100);
%   F1_TRANS.z1_wm2 = fix( (wm1-F1_TRANS.z1_wm1*100) /10 );
%   F1_TRANS.z1_wm3 = wm1 - (F1_TRANS.z1_wm1*100) - (F1_TRANS.z1_wm2*10);
  z1_wm1 = fix(wm1/100);
  z1_wm2 = fix( (wm1-z1_wm1*100) /10 );
  z1_wm3 = wm1 - (z1_wm1*100) - (z1_wm2*10);
  


  wm1 = [F1_TRANS.c.f.l.data.baseDir, filesep, T1_mixed_result_table(z1_taskID, 1).str_sb, filesep, T1_mixed_result_table(z1_taskID, 1).ssr_code, filesep, 'EEG_rec.mat'];
  wm2 = [F1_TRANS.c.f.w.dataDir, filesep, T1_mixed_result_table(z1_taskID, 1).str_sb, filesep, T1_mixed_result_table(z1_taskID, 1).ssr_code];
  mkdir(wm2);
  copyfile(wm1, wm2);
  
  wm1 = F1_TRANS.c.f.l.codeDir;
  cd(wm1)
  
  
      % Save variables
      %%%%%%%%%%%%%%%%
      TM_store.F1_TRANS = F1_TRANS;
      TM_store.z1_taskID = z1_taskID;
      TM_store.z1_wm0 = z1_wm0;
      TM_store.z1_wm1 = z1_wm1;
      TM_store.z1_wm2 = z1_wm2;
      TM_store.z1_wm3 = z1_wm3;
      w_file = [F1_TRANS.c.f.w.dir, filesep, 'tmp_Z1_stored.mat'];
      save(w_file,'TM_store','-v7.3');

      % Call: FBCSP__TM
      %%%%%%%%%%%%%%%%%
      % try
      %   FBCSP__TM
      %   wm_ok = 1;
      % catch
      %   wm_ok = 0;
      % end
      FBCSP__TM

      % Load variables
      %%%%%%%%%%%%%%%%
      % clear;
      % cd ..; cd ..; cd ..; cd ..; load('tmp_Z1_stored.mat');  % for normal TT
      tmp_reload = VA_TRANS.f.workDir;
% %       clearvars -except tmp_reload result
      clearvars -except tmp_reload
      cd(tmp_reload); load('tmp_Z1_stored.mat');  % for normal TT
      clearvars tmp_reload
      % load([V1_TRANS.f.HomeDir, filesep, 'Work', filesep, 'tmp_Z1_stored.mat']); cd(TM_store.F1_TRANS.w_TT.c.f.dir.work);
      % clear;
      % load('tmp_Z1_stored.mat');
      F1_TRANS = TM_store.F1_TRANS;
      z1_taskID = TM_store.z1_taskID;
      z1_wm0 = TM_store.z1_wm0;
      z1_wm1 = TM_store.z1_wm1;
      z1_wm2 = TM_store.z1_wm2;
      z1_wm3 = TM_store.z1_wm3;

      clearvars TM_store
      delete('tmp_Z1_stored.mat');
      % close_system(gcs, 0)  %  closes the specified system or subsystem window (gcs = 'sim_bandpass_singleBand') without save the model

% %   % Add actual classLabel field at z1_taskID index of T1_mixed_result_classLabels 
% %   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% % 
% %   % Load T1_mixed_result_table
% %   wm1 = [F1_TRANS.c.f.l.T1_result_table.dir, filesep, F1_TRANS.c.f.l.T1_result_table.fName];
% %   load(wm1)
% % 
% %   % Load T1_mixed_result_classLabels (if not the first z1_taskID running where did not store T1_mixed_result_classLabels before)
% %   if z1_taskID > 1
% %       % Load T1_mixed_result_classLabels
% %       wm1 = [F1_TRANS.c.f.s.T1_result_classLabels.dir, filesep, F1_TRANS.c.f.s.T1_result_classLabels.fName];
% %       load(wm1)
% %   end
% %   
% %   % Add actual ssr_code info:
% %   T1_mixed_result_classLabels{z1_taskID,1}.str_sb = T1_mixed_result_table(z1_taskID, 1).str_sb;
% %   T1_mixed_result_classLabels{z1_taskID,1}.ssr_code = T1_mixed_result_table(z1_taskID, 1).ssr_code;
% %   clearvars T1_mixed_result_table
% % 
% %   % Add actual classLabel field at z1_taskID index of T1_mixed_result_classLabels 
% %   T1_mixed_result_classLabels{z1_taskID,1}.all = result.orig.classLabels.all;
% %   T1_mixed_result_classLabels{z1_taskID,1}.opt = result.orig.classLabels.opt;
% %   T1_mixed_result_classLabels{z1_taskID,1}.smooth = result.orig.classLabels.smooth;
% %   %
% %   % T1_mixed_result_classLabels{z1_taskID,1}.opt.classLabels_at_refPeakPoint = add_DA(T1_mixed_result_classLabels{z1_taskID,1}.opt.classLabels_at_refPeakPoint);
% %   % T1_mixed_result_classLabels{z1_taskID,1}.opt.classLabels_at_taskPeakPoint = add_DA(T1_mixed_result_classLabels{z1_taskID,1}.opt.classLabels_at_taskPeakPoint);
% %   % T1_mixed_result_classLabels{z1_taskID,1}.smooth.classLabels_at_refPeakPoint = add_DA(T1_mixed_result_classLabels{z1_taskID,1}.smooth.classLabels_at_refPeakPoint);
% %   % T1_mixed_result_classLabels{z1_taskID,1}.smooth.classLabels_at_taskPeakPoint = add_DA(T1_mixed_result_classLabels{z1_taskID,1}.smooth.classLabels_at_taskPeakPoint);
% %   clearvars result
% %   
% %   % Save T1_mixed_result_classLabels
% %   save([F1_TRANS.c.f.s.T1_result_classLabels.dir, filesep, F1_TRANS.c.f.s.T1_result_classLabels.fName],'T1_mixed_result_classLabels','-v7.3');
% % 
% %   % clearvars T1_mixed_result_classLabels
% %   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% %   clearvars T1_mixed_result_classLabels
% % % % % % % %   % Copy "T1_mixed_result_classLabels.mat" from T1 to Results
% % % % % % % %   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% % % % % % % %   wm1 = [F1_TRANS.c.f.w.dir, filesep, 'T1', filesep, 'T1 [resultClassLabels].mat'];
% % % % % % % %   wm2 = [F1_TRANS.c.f.s.T1_result_classLabels.dir, filesep, F1_TRANS.c.f.s.T1_result_classLabels.fName];
% % % % % % % %   copyfile(wm1, wm2)
  % Add actual classLabel field at z1_taskID index of T1_mixed_result_classLabels 
  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  
  % Load T1_mixed_result_classLabels (if not the first z1_taskID running where did not store T1_mixed_result_classLabels before)
  if z1_taskID > 1
      % Load T1_mixed_result_classLabels
      wm1 = [F1_TRANS.c.f.s.T1_result_classLabels.dir, filesep, F1_TRANS.c.f.s.T1_result_classLabels.fName];
      load(wm1)
  end

  % Load 'T1 [resultClassLabels].mat' from 'T1' dir
  wm1 = [F1_TRANS.c.f.w.dir, filesep, 'T1', filesep, 'T1 [resultClassLabels].mat'];
  load(wm1)
  
  % Add actual row to T1_mixed_result_classLabels
  T1_mixed_result_classLabels{z1_taskID,1} = T1_result_classLabels{1,1};

  % Save T1_mixed_result_classLabels
  save([F1_TRANS.c.f.s.T1_result_classLabels.dir, filesep, F1_TRANS.c.f.s.T1_result_classLabels.fName],'T1_mixed_result_classLabels','-v7.3');

  % clearvars T1_mixed_result_classLabels
  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  clearvars T1_mixed_result_classLabels
  
  % Remove work dir
  %%%%%%%%%%%%%%%%%
  wm1 = [F1_TRANS.c.f.w.dir, filesep, 'T1']; if isfolder(wm1), rmdir(wm1, "s"); end
  wm1 = [F1_TRANS.c.f.w.dataDir]; if isfolder(wm1), rmdir(wm1, "s"); end

end







%% Functions

% function data = add_DA(data)
%     for wm_fold = 1:size(data,1)
%       wm0_t = data(wm_fold,1).target;
%       wm0_d = data(wm_fold,1).decoded;
%       wm_classList = unique(wm0_t);
%       % global DA:
%       %%%%%%%%%%%%
%       wm_da = 0;
%       for wm3 = wm_classList
%           wm4 = find(wm0_t==wm3);
%           wm_da = wm_da + (100*(size(find(wm0_d(wm4)==wm3),2)));
%       end
%       data(wm_fold,1).DA_global = wm_da / size(wm0_t,2);
%       % class DAs and balanced DA:
%       %%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       for wm3 = wm_classList
%           wm4 = find(wm0_t==wm3);
%           wm_classDa(1,wm3) = 100*(size(find(wm0_d(wm4)==wm3),2) / size(wm4,2));
%       end
%       data(wm_fold,1).DA_class = wm_classDa;
%       wm_da = sum(wm_classDa) / size(wm_classList,2);
%       data(wm_fold,1).DA_balanced = wm_da;
%     end
% end


%% Comments


% !!!!!!!!!!!!!! add ref and task DA peak based ref and task interval setup !!!!!!!!!!!!!!!!! 
% !!!!!!!!!!!!!! to speed up calc: in "E" version of FBCSP TT codes remove/optiaonallyRemove no-required evaluation steps !!!!!!!!!!!!!!!!! 
% !!!!!!!!!!!!!! add target and decoded classLabel save + DA for each class separately -> to FBCSP TT core -> move out to T1_result_table -> update the T1_mixed_result_table !!!!!!!!!!!!!!!!! 

% !!!!!!!!!!!!!! check later the permutation test opportunity for only this simplified option : what to do + how to run the code + what to add to T1_mixed_result_table !!!!!!!!!!!!!!!!! 



