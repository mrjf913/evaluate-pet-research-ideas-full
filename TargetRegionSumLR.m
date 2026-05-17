% 假设 table1 是一个一列的 cell 数组或 table（其中包含 table2 的变量名）
% 假设 table2 是一个 MATLAB table，包含了这些变量
table1 = readtable("BrainRegion27rankedColor.xlsx");
%%
table2 = readtable("suvrMCI.csv");
%%

% 如果 table1 是 table 类型，先提取成 cell 数组
if istable(table1)
    varNames = table1{:,1};  % 提取第一列变量名
else
    varNames = table1;  % 已经是 cell 数组
end

n = length(varNames);
if mod(n, 2) ~= 0
    error('table1 中的变量名数量不是偶数，无法两两配对相加。');
end

result = [];  % 用于保存结果列

% 循环处理每一对相邻变量名
for i = 1:2:n
    var1 = varNames{i};
    var2 = varNames{i+1};
    
    % 取出 table2 中对应的两列
    col1 = table2.(var1);
    col2 = table2.(var2);
    
    % 逐行相加
    sumCol = (col1 + col2)/2;
    
    % 把结果追加到结果矩阵中
    result = [result, sumCol];
end

% 可选：将结果转换为 table，并给列起名
numPairs = n / 2;
colNames = cell(1, numPairs);
for k = 1:numPairs
    colNames{k} = [varNames{2*k-1} '_RLsides_sum'];
end
resultTable = array2table(result, 'VariableNames', colNames);

% 假设你要提取 table1 中的 'VarA' 和 'VarB'
varsToAdd = {'scandate', 'ptid'};

% 从 table1 中取出对应列
subTable = table2(:, varsToAdd);

% 拼接到 table2 前面
RLsuvrTable = [subTable resultTable];

writetable(RLsuvrTable, 'RemakeMCIsuvrSum.csv')