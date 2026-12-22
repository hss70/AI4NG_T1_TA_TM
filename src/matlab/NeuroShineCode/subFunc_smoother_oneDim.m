


  function wf_out_data =  subFunc_smoother_oneDim(wf_in_data, wf_in_smoothDistance)
    % Input:
    % wf_in_data(1,wt)
    % wf_in_smoothDistance      % =0:notUsed, >0(=1 or larger):smoothDistance
    % Output:
    % wf_out_data(1,wt)
    if wf_in_smoothDistance == 0
        wf_out_data = wf_in_data;
    else
        % Smoothing
        wf.m2 = wf_in_smoothDistance;
        wf.m = NaN(2*wf.m2 +1, size(wf_in_data,2) +(2*wf.m2) );
        for ws = - wf.m2 : wf.m2
            wf.m(ws + wf.m2 +1, ...
                wf.m2 + ws +1 : wf.m2 + ws + size(wf_in_data,2)) = ...
                    wf_in_data(1,:);
        end
        wf_out_data(1, 1:size(wf_in_data,2)) = ...
            nanmean( wf.m(:, wf.m2+1 : wf.m2+size(wf_in_data,2)),1 );
    end
  end





