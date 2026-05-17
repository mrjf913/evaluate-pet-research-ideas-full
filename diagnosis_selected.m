%%
clc;
clear;
examdate = readtable("All_Subjects_DXSUM_05Nov2024.csv");

% 切片表格
examdate_table = examdate(:, [3,6,7]);%3--RID;6--EXAMDATE;7--DIAGNOSIS

% % 将切片后的子表格转换为矩阵
% examdate_matrix = table2array(examdate_table);

%!!!!!!!!!!探针不同，scan文件位置不同
scandate = readtable("tau68WithApoe\TauDataWithApoe.csv");%探针为Tau

%！！！！！！！！探针不同这里的列索引可能不同
%切片表格
scandate_table = scandate(:,[2,6]);%2--RID;6--SCANDATE

% %将表格转化为矩阵
% scandate_matrix = table2array(scandate_table);

disp(examdate_table)
disp("下面是扫描日期")
disp(scandate_table)
%%
%计算scandate_table的行数和列数
disp("scandate行数和列数")
scan_row = height(scandate_table)
scan_colume = width(scandate_table)
%计算examdate_table的行数和列数
disp("examdate行数和列数")
exam_row = height(examdate_table)
exam_colume = width(examdate_table)
%计算RID的最大值
disp("RID最大值")
RID_max = max(scandate_table{:,1})
%%
scanrow_diag = [0,0];

for i = 1:scan_row
   
    daydiff2diag = [Inf;Inf];
    for j = 1:exam_row
        if examdate_table{j, "RID"} == scandate_table{i,"RID"}
            % 创建一个有指定列名的空数列                
            day_diff = abs(days(scandate_table{i,"SCANDATE"} - ...
                examdate_table{j,"EXAMDATE"})); 
            if day_diff <= min(daydiff2diag(1,:))
                daydiff2diag(1,end + 1) = day_diff;
                daydiff2diag(2,end) = examdate_table{j,"DIAGNOSIS"};
            end
        end
    end
    daydiff2diag(:,1) = [];
    fprintf('第 %d个个体扫描和诊断时间差序列\n', i);
    disp(daydiff2diag)
    if ~isempty(daydiff2diag)
        [MindayDiff, diagIndex] = min(daydiff2diag(1, :));
        scanrow_diag(end+1) = daydiff2diag(2,diagIndex);%该个体在scan数据中的行索引
    else
        fprintf('第%d个个体没有诊断数据/n',i);
    end
   
end
scanrow_diag(:,1) = [];
disp("scan文件行索引对应的诊断情况：")
disp(scanrow_diag)
writematrix(transpose(scanrow_diag), 'tau68WithApoe\tau68_indi2diag.csv');
%writematrix(transpose(scanrow_diag), 'amy_indi2diag.csv');
%！！！！！！！！！！文件名根据探针而变
%%
%查看TRACER这一列是否是字符串
tracerType = class(scandate(3,"TRACER"));
disp('TRACER列的数值类型为：')
disp(tracerType)
disp(scandate(3,"TRACER"))
%%
% ScanrowDiag_transed = tranpose(scanrow_diag);%转置矩阵：第一列scan数据的个体索引
                                             %第二列：个体对应的诊断结果
%！！！！！！！！！不同探针文件名要改                                             
ScanrowDiag_transed = readmatrix('tau68WithApoe\tau68_indi2diag.csv');%tau
% ScanrowDiag_transed = readmatrix('amy_indi2diag.csv');%Aβ
disp(size(ScanrowDiag_transed));
%%
%!!!!!!!!!
cn_suvr = zeros(1,36);%存储CN个体的suvr
mci_suvr = zeros(1,36);%MCI
ad_suvr = zeros(1,36);%AD，尺寸根据脑区个数确定，具体数值为：脑区个数+2（RID和示踪剂）
% tracerdisting = {'FBB','FBP'}
for i = 1:height(ScanrowDiag_transed)
    if ScanrowDiag_transed(i,2) == 1
        indiv_index1 = ScanrowDiag_transed(i,1);
%         cn_suvr(end+1,:) = table2array(scandate(indiv_index1,[2, 177, 213, ...
%             193, 285, 297, 201, 307, 283, 149, 199, 165, 285, 307, 297, 161, ...
%             205, 201, 245, 281, 261, 315, 327, 269, 337, 313, 217, 267, 233, ...
%             315, 337, 327, 229, 273, 269, 2]));%此处索引的列只能是数值数据
                                              %这是探针为Aβ的情况
                                             %!!!!!!!!!不同探针脑区列索引不同
        cn_suvr(end+1,:) = table2array(scandate(indiv_index1,[2, 172, 208, ...
            188, 280, 292, 196, 302, 278,144, 194, 160, 280, 302, 292,156,  ...
            196,240, 276, 256, 310, 322, 264, 332, 308,212, 262, 228, 310, ...
            200, 332, 322, 224, 268, 264, 2]));%Tau
        

        %在suvr的最后一列添加FBB和FBP的区别因子
        %！！！！！！！！！不同探针示踪剂可能要改
        if strcmp(scandate{indiv_index1, "TRACER"}, 'FTP')%tau
%         if strcmp(scandate{indiv_index1, "TRACER"}, 'FBB')%amy

            cn_suvr(end,36) = 0;
        elseif strcmp(scandate{indiv_index1, "TRACER"}, 'MK6240')%tau
%         elseif strcmp(scandate{indiv_index1, "TRACER"}, 'FBP')%amy
            cn_suvr(end,36) = 1;
        else
            disp('发生错误！')
        end

    elseif ScanrowDiag_transed(i,2) == 2
        indiv_index2 = ScanrowDiag_transed(i,1);
%         mci_suvr(end+1,:) = table2array(scandate(indiv_index2,[2, 177, 213, ...
%             193, 285, 297, 201, 307, 283, 149, 199, 165, 285, 307, 297, 161, ...
%             205, 201, 245, 281, 261, 315, 327, 269, 337, 313, 217, 267, 233, ...
%             315, 337, 327, 229, 273, 269, 2]));%最后一列随便都行，反正都会被0/1取代
                                              %Aβ
        mci_suvr(end+1,:) = table2array(scandate(indiv_index2,[2, 172, 208, ...
            188, 280, 292, 196, 302, 278,144, 194, 160, 280, 302, 292,156,  ...
            196,240, 276, 256, 310, 322, 264, 332, 308,212, 262, 228, 310, ...
            200, 332, 322, 224, 268, 264, 2]));%Tau

        if strcmp(scandate{indiv_index2, "TRACER"}, 'FTP')%tau
%         if strcmp(scandate{indiv_index1, "TRACER"}, 'FBB')%amy
            mci_suvr(end,36) = 0;
        elseif strcmp(scandate{indiv_index2, "TRACER"}, 'MK6240')%tau
%         elseif strcmp(scandate{indiv_index1, "TRACER"}, 'FBP')%amy
            mci_suvr(end,36) = 1;%这里的3根据zeros的尺寸确定
        else
            disp('发生错误！')
        end

    elseif ScanrowDiag_transed(i,2) == 3
        indiv_index3 = ScanrowDiag_transed(i,1);
%         ad_suvr(end+1,:) = table2array(scandate(indiv_index3,[2, 177, 213, ...
%             193, 285, 297, 201, 307, 283, 149, 199, 165, 285, 307, 297, 161, ...
%             205, 201, 245, 281, 261, 315, 327, 269, 337, 313, 217, 267, 233, ...
%             315, 337, 327, 229, 273, 269, 2]));%Aβ
        ad_suvr(end+1,:) = table2array(scandate(indiv_index3,[2, 172, 208, ...
            188, 280, 292, 196, 302, 278, 144, 194, 160, 280, 302, 292, 156,  ...
            196,240, 276, 256, 310, 322, 264, 332, 308,212, 262, 228, 310, ...
            200, 332, 322, 224, 268, 264, 2]));%Tau

        if strcmp(scandate{indiv_index3, "TRACER"}, 'FTP')%tau
%         if strcmp(scandate{indiv_index1, "TRACER"}, 'FBB')%amy            
            ad_suvr(end,36) = 0;
        elseif strcmp(scandate{indiv_index3, "TRACER"}, 'MK6240')%tau
%         elseif strcmp(scandate{indiv_index1, "TRACER"}, 'FBP')%amy            
            ad_suvr(end,36) = 1;
        else
            disp('发生错误！')
        end
    end
end
%！！！！！！！不同探针存储文件夹要改
writematrix(cn_suvr,'tau68\cn_suvr.csv');
writematrix(mci_suvr,'tau68\mci_suvr.csv');
writematrix(ad_suvr,'tau68\ad_suvr.csv');
% writematrix(cn_suvr,'amy\cn_suvr.csv');
% writematrix(mci_suvr,'amy\mci_suvr.csv');
% writematrix(ad_suvr,'amy\ad_suvr.csv');

