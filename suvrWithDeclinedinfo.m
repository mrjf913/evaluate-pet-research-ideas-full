%% 读入有恶化的被试数据
T = readtable('RFspss9demo30regionDecline.xlsx');
%%
%初始化新变量declinedLogic（0：没有恶化；1：恶化了）
declinedLogic = zeros(209, 1);
n = height(T);

i = 1;
while i <= n
    current_ptid = T.ptid{i};
    j = i;
    % 找出连续的相同 ptid
    while j <= n && strcmp(T.ptid{j}, current_ptid)
        j = j + 1;
    end
    idx_range = i:j-1;  % 当前 ptid 的索引范围

    % diagnosis_decline 判断
    diag_values = T.Diagnosis(idx_range);
    scan_dates = T.scandate(idx_range);

    % 找到最早扫描日期对应的 diagnosis
    [~, baseline_idx] = min(scan_dates);
    baseline_diag = diag_values(baseline_idx);
    
    for k = i:j-1
        % 逐行判断是否存在 diagnosis > baseline
        CurrentDiag = T.Diagnosis(k);
        if CurrentDiag > baseline_diag
            declinedLogic(k) = 1;
        else
            declinedLogic(k) = 0;
        end
    end
    % 跳到下一个 ptid 段
    i = j;
end

T.DeclinedLogic = declinedLogic;

writetable(T, 'suvrWithDeclinedInfo.xlsx')