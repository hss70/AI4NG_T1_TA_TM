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

% F1_TRANS.root.c.f.dir.code = [F1_TRANS.root.c.f.dir.base, filesep, 'Code'];
F1_TRANS.root.c.f.dir.work = [F1_TRANS.root.c.f.dir.base, filesep, 'Work'];


%% Delete 'tmp_Z1_stored.mat' if exists

wm1 = [F1_TRANS.root.c.f.dir.work, filesep, 'tmp_Z1_stored.mat'];
if isfile(wm1)
  delete(wm1);
end


%% Call FBCSP__TM

% T1_TA_TM_v2
FBCSP__TM



%% Comments






