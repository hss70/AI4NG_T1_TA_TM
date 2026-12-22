function m = FBCSP_montage_config(EEGConfig)
% FBCSP_MONTAGE_CONFIG Channel setup for a recording, from its metadata.json.
%
%   m = FBCSP_montage_config(EEGConfig)
%
%   EEGConfig is the decoded metadata.json (saved as EEG_config.mat by
%   batchConvertCsvToMat). Uses EEGConfig.Montage when present; otherwise
%   falls back to the Neubiq rule based on EEGConfig.EEGChannels (3 or 8).
%
%   Returned fields map onto VA_TRANS.c.prep.EEG.*:
%     m.name, m.chNumber, m.trigCh, m.chIDs, m.recNames, m.usedNames, m.dummyNames
%
%   Row layout of EEG_rec after batchConvertCsvToMat:
%     EEGChannels == 3 : rows 1-3 EEG, row 4 trigger
%     EEGChannels == 8 : rows 1-8 EEG, row 9 trigger
%
%   Names are case-insensitive; a "Flex" prefix and + - _ / spaces are ignored,
%   so "FlexMI+FlexVEP" means MIVEP. "MI" on an 8-channel recording uses
%   channels 1-3 only (C3/CZ/C4, trigger row 9). Unknown names, or a montage that does not
%   fit EEGChannels, fall back to the Neubiq rule with a warning.
%   To add a montage, add a case below.

    if isfield(EEGConfig, 'Montage') && ~isempty(EEGConfig.Montage)
        rawMontage = strtrim(char(EEGConfig.Montage));
    else
        rawMontage = '';
    end
    montage = normaliseName(rawMontage);
    devCh = EEGConfig.EEGChannels;

    switch montage
        case 'MI'      % FlexEEG 3 channels (motor imagery)
            % On an 8-channel recording only channels 1-3 (C3/CZ/C4) are used,
            % trigger in row 9; channels 4-8 are ignored.
            m = mk(3, devCh + 1, 1:3, {'C3';'CZ';'C4'}, ...
                   {'F3';'F4';'T7';'T8';'P3';'P4'});
        case 'MIVEP'   % FlexEEG 3b5m: motor + visual
            m = mk(8, 9, 1:8, {'C3';'CZ';'C4';'P3';'O1';'P7';'OZ';'PZ'}, '');
        case 'MIF'     % FlexEEG MIF 8 channels
            m = mk(8, 9, 1:8, {'C4';'C6';'C2';'CZ';'FZ';'C1';'C3';'C5'}, ...
                   {'FP1';'FP2';'F7';'F8';'T7';'T8';'P3';'P4'});
        case 'MIF8B'   % FlexEEG 8b (MIF variant with FCZ instead of FZ)
            m = mk(8, 9, 1:8, {'C4';'C6';'C2';'CZ';'C1';'FCZ';'C3';'C5'}, '');
        case 'VEP'     % FlexEEG 5m: channels 4-8 of an 8-channel recording
            m = mk(5, 9, 4:8, {'P3';'O1';'P7';'OZ';'PZ'}, '');
        case ''        % No Montage in metadata: Neubiq behaviour
            m = neubiqDefault(devCh);
            montage = sprintf('default%d', devCh);
        otherwise
            % Unknown name: fall back to the Neubiq channel-count rule
            warning('FBCSP:montageFallback', ...
                'Unknown Montage "%s" in metadata.json; using the default for EEGChannels=%d.', rawMontage, devCh);
            m = neubiqDefault(devCh);
            montage = sprintf('default%d', devCh);
    end
    m.name = montage;

    % The montage must fit the recorded channels (trigger is row devCh+1)
    if max(m.chIDs) > devCh || m.trigCh ~= devCh + 1
        warning('FBCSP:montageFallback', ...
            'Montage "%s" needs channels %d-%d and trigger %d, but the recording has EEGChannels=%d; using the default.', ...
            rawMontage, min(m.chIDs), max(m.chIDs), m.trigCh, devCh);
        m = neubiqDefault(devCh);
        m.name = sprintf('default%d', devCh);
    end
end

function name = normaliseName(raw)
% Accept the app's names, e.g. "FlexMI+FlexVEP" -> MIVEP, "FlexMIF" -> MIF
    name = upper(raw);
    name = strrep(name, 'FLEX', '');
    name = regexprep(name, '[\s+\-_/]', '');
end

function m = neubiqDefault(devCh)
    if devCh == 3
        m = mk(3, 4, 1:3, {'C3';'CZ';'C4'}, ...
               {'F3';'FZ';'F4';'P3';'PZ';'P4';'T7';'T8'});
    elseif devCh == 8
        m = mk(8, 9, 1:8, {'C3';'CZ';'C4';'P3';'O1';'P7';'OZ';'PZ'}, ...
               {'F3';'FZ';'F4';'P3';'PZ';'P4';'T7';'T8'});
    else
        error('FBCSP:montage', ...
            'EEGChannels=%d is not supported (only 3 or 8).', devCh);
    end
end

function m = mk(chNumber, trigCh, chIDs, recNames, dummyNames)
    m.chNumber   = chNumber;
    m.trigCh     = trigCh;
    m.chIDs      = chIDs;
    m.recNames   = recNames;
    m.usedNames  = recNames;
    m.dummyNames = dummyNames;
end
