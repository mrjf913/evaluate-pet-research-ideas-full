%% 读入ptid和scandata序列，读入suvr序列
codeDataPre = readtable("ptidSPSSFullDecline.csv");
suvrDataPre = readtable("RandomForestData.xlsx");
suvrData = suvrDataPre(:, [1, 2, 7:36]);
%% 将两组数据中重复的数据剔除
[~, idx] = unique(codeDataPre(:, {'ptid', 'scandate'}), 'rows', 'stable');  % 'stable' 保持原顺序

% 通过索引保留唯一的行
codeData_unique = codeDataPre(idx, :);

[~, idx_] = unique(suvrData(:, {'ptid', 'scandate'}), 'rows', 'stable');  % 'stable' 保持原顺序

% 通过索引保留唯一的行
suvrData_unique = suvrData(idx_, :);
writetable(codeData_unique, "ptidSPSSFullDecline_unique.csv");
writetable(suvrData_unique,"RandomForestData_unique.xlsx");
%%
codeData_unique = readtable("ptidSPSSFullDecline_unique.csv");
suvrData_unique = readtable("RandomForestData_unique.xlsx");
%%
disp(strcodeData_unique.scandate(1));
%%
disp(class(codeDataPre.ptid(1)))
logic = strcmp(codeDataPre.ptid{1},suvrData.ptid{1})
%% 有条件按顺序遍历codeDataPre，生成suvrData的行序
idx_1 = zeros(1752, 1);
for i = 1:1752
    for j = 1:1752
        if strcmp(codeData_unique.ptid{i}, suvrData_unique.ptid{j}) && codeData_unique ...
                .scandate(i) == suvrData_unique.scandate(j)
            idx_1(j) = i;
            disp(i);
            break
        end
    end
end
%%
writematrix(idx_1, "index.xlsx" )
%%
idx = readmatrix('index.xlsx');

%初始化排好序的suvrdata
suvrDataRanked = suvrData_unique;
for i = 1:1752
    idx_current = idx(i);
    suvrDataRanked(idx_current, :) = suvrData_unique(i,:);
end
writetable(suvrDataRanked, 'RandomForestData_ranked.xlsx');
%%
a = randperm(1752);
disp(a(a));
%% 将suvrData7：36列按照新行序重新排列
suvrDataReranked = suvrDataRanked(:, 3:32);
%% 将codeDataPre和新行序的suvrData拼到一起
codeData_unique_suvr = [codeData_unique, suvrDataReranked];
%%
writetable(codeData_unique_suvr, 'RFspss9demo30region.xlsx');
%%
% 创建一个 5x3 的矩阵 A
A = rand(5, 3);  
disp('原始矩阵 A：');
disp(A);

% 给定索引序列
index = [4, 2, 3, 1, 5];
disp(class(index))
% 按照索引重新排列行
B = A(index, :);
disp('重新排列后的矩阵 B：');
disp(B);
