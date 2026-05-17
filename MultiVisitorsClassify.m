%% 整理随访数据
%% 在"SuvrWithPtidScandate.csv"的第二列后加apoe4数量
suvrRow2apoe = readmatrix('suvrRow2apoe.csv')
%%
apoe4CountsTablecorr = array2table(suvrRow2apoe, "VariableNames",{'Apoe4Counts'});
SuvrData = [SuvrData(:,1:2) apoe4CountsTablecorr SuvrData(:,3:end)];
%% 在第三列后加诊断结果
suvrRow2diag = readmatrix('SuvrRowDiagnosis.csv');
diagCodeTable = array2table(suvrRow2diag(:,2), "VariableNames",{'Diagnosis'});
SuvrData = [SuvrData(:,1:3) diagCodeTable SuvrData(:,4:end)];
%%
writetable(SuvrData, 'SuvrWithIdDateDiagApoe.csv')
%% 随访数据提取
SuvrWith4Infor = readtable('SuvrWithIdDateDiagApoe.csv');
%% 将随访数据存储到csv文件中
groupColumn = SuvrWith4Infor.ptid;  % 第2列，也可以改成 T.Group 取变量名
if iscell(groupColumn)
    groupColumn = string(groupColumn);  % cell 转 string
end

% 找出唯一的分组名
[G, ~, ic] = unique(groupColumn);

% 统计每组出现的次数
counts = accumarray(ic, 1);

% 只处理重复（出现超过1次）的组
dupGroups = G(counts > 1);

% 创建输出文件夹（可选）
outputFolder = 'MutipleVisitorsData';
if ~exist(outputFolder, 'dir')
    mkdir(outputFolder);
end

% 遍历每个重复组并导出
for i = 1:length(dupGroups)
    groupName = dupGroups(i);
    rows = groupColumn == groupName;
    Suvr_sub = SuvrWith4Infor(rows, :);

    % 文件名处理（去除非法字符）
    safeName = matlab.lang.makeValidName(char(groupName));
    fileName = fullfile(outputFolder, [safeName, '.csv']);

    % 写入 CSV 文件
    writetable(Suvr_sub, fileName);
end

disp('导出完成。');
