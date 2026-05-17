% 假设你的原始表为 T
% 变量: 'ptid' (string or categorical), 'scandate' (datetime), 'diagnosis' (numeric)
T = readtable('RFspss9demo30regionDecline.xlsx');

% 初始化新变量
T.afterDeclineLogic = NaN(height(T), 1);  % 先设为 NaN，之后填充

% 找到所有唯一的 ptid
unique_ids = unique(T.ptid);

% 第一步：添加 afterDeclineLogic
for i = 1:length(unique_ids)
    id = unique_ids(i);
    
    % 提取该被试的数据块（连续的）
    idx = strcmp(T.ptid, id) == 1;
    subT = T(idx, :);
    
    % 找到该被试最小的 diagnosis 值
    min_diag = min(subT.Diagnosis);
    
    % 与最小值比较，设置逻辑值
    logic_vals = subT.Diagnosis > min_diag;  % 1 if worse than min
    % 若相同则为0
    T.afterDeclineLogic(idx) = logic_vals;
end
writetable(T, 'RFspss9demo30regionAfterDecline.xlsx')
%%
% 第二步：平衡 afterDeclineLogic 中 0 和 1 的数量
rowsToKeep = false(height(T), 1);  % 最终保留的行标志

for i = 1:length(unique_ids)
    id = unique_ids(i);
    idx = strcmp(T.ptid ,id) == 1;
    subT = T(idx, :);
    
    % 找出0和1的行
    idx0 = find(subT.afterDeclineLogic == 0);
    idx1 = find(subT.afterDeclineLogic == 1);
    
    n0 = numel(idx0);
    n1 = numel(idx1);
    nKeep = min(n0, n1);  % 要保留的数量
    
    % 随机选择要保留的行（也可以保留前n个，看你需求）
    keep_idx0 = idx0(1:nKeep);
    keep_idx1 = idx1(1:nKeep);
    
    % 转换为原表索引
    fullIdx = find(idx);
    rowsToKeep(fullIdx(keep_idx0)) = true;
    rowsToKeep(fullIdx(keep_idx1)) = true;
end

% 最终只保留这些行
T_balanced = T(rowsToKeep, :);

writetable(T_balanced, ' RFspss9demo30regionAfterDecline0Equal1.xlsx')