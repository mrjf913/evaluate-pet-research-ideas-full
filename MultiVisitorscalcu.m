% 读取CSV文件
T = readtable('ptidSPSSageMMSE.CSV');  % 替换为你的文件名

% 确保 scandate 是 datetime 类型
if ~isdatetime(T.scandate)
    T.scandate = datetime(T.scandate, 'InputFormat', 'yyyy-MM-dd');
end

% 初始化新变量
n = height(T);
ptid_count = zeros(n, 1);
diagnosis_decline = zeros(n, 1);

% 主循环：遍历每段连续的相同 ptid
i = 1;
while i <= n
    current_ptid = T.ptid{i};
    j = i;
    % 找出连续的相同 ptid
    while j <= n && strcmp(T.ptid{j}, current_ptid)
        j = j + 1;
    end
    idx_range = i:j-1;  % 当前 ptid 的索引范围

    % ptid_count
    ptid_count(idx_range) = length(idx_range);

    % diagnosis_decline 判断
    diag_values = T.Diagnosis(idx_range);
    scan_dates = T.scandate(idx_range);

    % 找到最早扫描日期对应的 diagnosis
    [~, baseline_idx] = min(scan_dates);
    baseline_diag = diag_values(baseline_idx);

    % 判断是否存在任何一个 diagnosis > baseline
    if any(diag_values > baseline_diag)
        diagnosis_decline(idx_range) = 1;
    else
        diagnosis_decline(idx_range) = 0;
    end

    % 跳到下一个 ptid 段
    i = j;
end

% 添加新变量到表格中
T.ptid_count = ptid_count;
T.diagnosis_decline = diagnosis_decline;
writetable(T, 'ptidSPSSFullDecline.csv')
%%
% 只保留每个 ptid 中 scandate 最早的那一行
i = 1;
keep_rows = false(n, 1);  % 初始化逻辑索引
while i <= n
    current_ptid = T.ptid{i};
    j = i;
    while j <= n && strcmp(T.ptid{j}, current_ptid)
        j = j + 1;
    end
    idx_range = i:j-1;

    % 找出最早 scandate 的行（保留第一个最早的）
    scan_dates = T.scandate(idx_range);
    [~, min_idx_rel] = min(scan_dates);
    keep_rows(idx_range(min_idx_rel)) = true;

    i = j;
end

% 应用筛选，得到最终结果
T_final = T(keep_rows, :);

% 保存为新的 CSV 文件（可选）
writetable(T_final, 'ptidSPSSshortDecline.csv');
