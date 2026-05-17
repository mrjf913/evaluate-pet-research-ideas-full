% 假设你的矩阵叫 A
A = readmatrix('NetworkCorrelationZvalue_CN-AD.csv');

% 1. 提取上三角（不含对角线）索引
n = size(A, 1);
[row, col] = find(triu(ones(n), 1));  % 上三角索引（不含对角线）

% 2. 获取对应的上三角元素的值
values = A(sub2ind(size(A), row, col));

% 3. 取其绝对值并排序
abs_values = abs(values);
[sorted_vals, sort_idx] = sort(abs_values, 'descend');
 
% 4. 取前三分之一
num_total = length(values);
num_top = 250;
top_idx = sort_idx(1:num_top);

% 5. 获取对应的原始矩阵中的索引
top_row = row(top_idx);
top_col = col(top_idx);

% 6. 输出索引（或进一步处理）
result_indices = [top_row, top_col];

% 可选：打印或查看前几项
disp('Top 1/30 largest absolute value indices (upper triangle):');
disp(result_indices);
%%
 disp(class(result_indices(1)));

BrainName = readtable('BrainRegion.xlsx');

brainIndex = reshape(result_indices, [], 1);

brainIndex_unique = unique(brainIndex, 'stable');
brainIndex_sorted = sort(brainIndex_unique);

BrainRegion = BrainName.BrainRegion(brainIndex_unique)
%%
disp(BrainRegion);
%%
writecell(BrainRegion, 'BrainRegion_HighZvalue.csv');