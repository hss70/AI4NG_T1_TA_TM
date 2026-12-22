
tmp.wm1 = getenv('FBCSP_DESKTOP_ROOT');
tmp.wm2 = [tmp.wm1,'\Biosig 3.2.0']; addpath(genpath(tmp.wm2));
tmp.wm2 = [tmp.wm1,'\EEG Lab\eeglab14_1_1b']; addpath(genpath(tmp.wm2));
tmp.wm2 = [tmp.wm1,'\Mutual info tools']; addpath(genpath(tmp.wm2));
tmp.wm2 = [tmp.wm1,'\RCSP_Toolbox_GPL']; addpath(genpath(tmp.wm2));
tmp.wm2 = [tmp.wm1,'\shadedErrorBar']; addpath(genpath(tmp.wm2));
tmp.wm2 = [tmp.wm1,'\W csc plus']; addpath(genpath(tmp.wm2));
clearvars tmp


