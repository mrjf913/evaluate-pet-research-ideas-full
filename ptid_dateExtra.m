%%
clc;
clear;

suvr = readtable('subject.csv');
disp(suvr(1,:));
disp(size(suvr));
%% 
suvr.ptid_scandate = erase(suvr.ptid_scandate,{'E:\PET_brainnet\tauimage\nomalized_all\nsw','_00001.nii,1'});
disp(suvr.ptid_scandate(1));   % {'002_S_0413_20170621152221'}
%%  将第一列冗余信息删除，分割出ptid、scandate两列
parts = split(suvr.ptid_scandate, '_');
disp(parts(1)); %{'002'}    {'S'}    {'0413'}    {'20170621152221'}

ptid = arrayfun(@(i) strjoin(parts(i, 1:3), '_'), 1:size(parts, 1), 'UniformOutput', false);
scandate = parts(:,4);
scandate_new = extractBefore(scandate, 9);

% 创建结果数组
scandate_right = cell(size(scandate_new));

for i = 1:numel(scandate_new)
    % 提取字符串的各部分
    date_str = scandate_new{i};
    
    % 格式化为 'yyyy/mm/dd' 形式
    formatted_str = [date_str(1:4), '/', date_str(5:6), '/', date_str(7:8)];
    
    % 保存结果
    scandate_right{i} = formatted_str;
end

% 显示结果
disp(scandate_right);

disp(scandate_right(1010));%{'20160713'}
disp(ptid(1001));%{'067_S_2301'}
%%
SuvrWithPtidScandate = addvars(suvr, scandate_right, ptid', 'Before', 1, 'NewVariableNames', {'scandate', 'ptid'});
SuvrWithPtidScandate_new = removevars(SuvrWithPtidScandate,'ptid_scandate');
%%  存储新suvr文件
writetable(SuvrWithPtidScandate_new, 'SuvrWithPtidScandate.csv');