% Task manager (TM) for
% Graphical User Interface (GUI) based execution of the filter-bank common spatial patterns (FBCSP) framework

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


%% Load "cf_GUI_default.mat"
    
    % % % % Select config file:
    % tmp_dir = pwd;
    cd(F1_TRANS.root.c.f.dir.work)
    [wm_filename, wm_filepath] = uigetfile(strcat('cf_GUI_default.mat'),'Load config');
    if sum(wm_filename==0) && sum(wm_filepath==0)     % Cancel/ESC 
        cd(F1_TRANS.root.c.f.dir.code)
        fprintf('Running: Canceled.\n')
        return
    end
    tmp_F1_TRANS = F1_TRANS;
    load([wm_filepath, wm_filename]);
    F1_TRANS.root = tmp_F1_TRANS.root;
    clearvars tmp_F1_TRANS
    % cd(tmp_dir)
    cd(F1_TRANS.root.c.f.dir.code)
    
    % % % % % Use default config file:
    % load([F1_TRANS.root.c.f.dir.work, filesep, 'cf_GUI_default.mat']);
    
%%

% % % %       % Save variables
% % % %       %%%%%%%%%%%%%%%%
% % % %       % F1_TRANS.w_TT = F1_TRANS.w_TT;
% % % %       TM_store.F1_TRANS = F1_TRANS;
% % % %       TM_store.z1_wm0 = z1_wm0;
% % % %       TM_store.z1_wm1 = z1_wm1;
% % % %       TM_store.z1_wm2 = z1_wm2;
% % % %       TM_store.z1_wm3 = z1_wm3;
% % % %       TM_store.F1_TRANS.TT.c.EEG_rec_sr__for__FBCSP__cf_TT_A1_prep = F1_TRANS.TT.c.EEG_rec_sr__for__FBCSP__cf_TT_A1_prep;
% % % %       w_file = [F1_TRANS.root.c.f.dir.work, filesep, 'tmp_Z1_stored.mat'];
% % % %       save(w_file,'TM_store','-v7.3');
% % % %       w_file = [F1_TRANS.w_TT.c.f.dir.work, filesep, 'T1 Multi', filesep, z1_subdir, filesep, 'Work', filesep, 'tmp_Z1_stored.mat'];
% % % %       save(w_file,'TM_store','-v7.3');
      % Save variables
      %%%%%%%%%%%%%%%%
      TM_store.F1_TRANS = F1_TRANS;
      w_file = [F1_TRANS.root.c.f.dir.work, filesep, 'tmp_Z1_stored.mat'];
      save(w_file,'TM_store','-v7.3');

%%

% T1_TA_TM_v2
FBCSP__TM

%%

% % % %       % Load variables
% % % %       %%%%%%%%%%%%%%%%
% % % %       clear;
% % % %       try
% % % %         load('tmp_Z1_stored.mat');
% % % %       catch
% % % %         try
% % % %           cd ..; cd 'Work';  load('tmp_Z1_stored.mat');
% % % %         catch
% % % %           % % % % % % % % % % % % % % % % cd ..; cd ..; cd ..; cd ..;  load('tmp_Z1_stored.mat');
% % % %         end
% % % %       end
% % % %       % load([V1_TRANS.f.HomeDir, filesep, 'Work', filesep, 'tmp_Z1_stored.mat']); cd(TM_store.F1_TRANS.w_TT.c.f.dir.work);
% % % %       % clear;
% % % %       % load('tmp_Z1_stored.mat');
% % % %       F1_TRANS = TM_store.F1_TRANS;
% % % %       z1_wm1 = TM_store.z1_wm1;
% % % %       z1_wm2 = TM_store.z1_wm2;
% % % %       % % % % z1_wm3 = TM_store.z1_wm3;
% % % % 
% % % %       delete('tmp_Z1_stored.mat');
      try
        delete([V1_TRANS.f.HomeDir, filesep, 'Work', filesep, 'tmp_Z1_stored.mat']);
      catch
        delete([VA_TRANS.f.workDir, filesep, 'tmp_Z1_stored.mat']);
      end
      % wm1 = [VA_TRANS.f.workDir, filesep, 'tmp_Z1_stored.mat'];
      % if isfile(wm1)
      %   delete(wm1)
      % end



%% Comments






