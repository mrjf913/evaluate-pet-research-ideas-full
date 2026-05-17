node_raw = readcell('Node_AAL90New.txt');
node_needed = readcell('BrainRegion27rankedStructure.xlsx');
node_need = node_needed(3:2:end, :);
Fullname = readcell("AALregion.xlsx");
%%
cell1 = node_need;
Fullname_ = Fullname(:, 1);

idx = ismember(Fullname_, cell1);
%%
cell2 = node_raw(2:end, :);
cell2_filtered = cell2(idx, :);
%%
% 初始化输出 cell2_sorted，大小为 cell1 长度 × 列数
cell2_sorted = cell(length(cell1), size(node_raw, 2));

% 按照 cell1 顺序查找并填充
for i = 1:length(cell1)
    % 找到 cell2 中最后一列匹配 cell1{i} 的行索引
    idx_ = find(strcmp(Fullname_, cell1{i}));
    if ~isempty(idx_)
        % 如果有多个匹配，只取第一个（可根据实际需要改）
        cell2_sorted(i, :) = cell2(idx_(1), :);
    else
        % 如果没找到，填空（或报错）
        warning('cell1 中的 "%s" 在 cell2 中未找到。', cell1{i});
        cell2_sorted(i, :) = {[]};  % 或者留空
    end
end
%%
writecell(cell2_sorted, 'NodeCorr30StructureRside.xlsx');