apoe_data = readtable("18F-AV1451_Genotype_Cohort_APOERES_16Jul2025.csv");

% 切片表格
apoe_table = apoe_data(:, [2,5]);%4--PTID;15--apoE等位基因型

SuvrData = readtable("SuvrWithPtidScandate.csv");
% SuvrData = readtable("suvrCN.csv");

%%
disp(class(apoe_table.GENOTYPE));%类型：char
%% 生成4出现个数的数组
genotype = apoe_table.GENOTYPE;
apoe4Counts = cellfun(@(s) count(s, '4'), genotype);
% disp(apoe4Counts);
%%
apoe4CountsTable = array2table(apoe4Counts, 'VariableNames', {'Apoe4Counts'});
apoe_table.GENOTYPE = apoe4CountsTable.Apoe4Counts;
%% 生成apoe阳性阴性和suvr数据行索引之间的关系
suvrRow = height(SuvrData);
apoeRow = height(apoe_table);
suvrRow2apoe = [0;0];

for i = 1:suvrRow
    suvrPtid = SuvrData.ptid{i};%类型：char
    for j = 1:apoeRow
        apoePtid = apoe_table.PTID{j};
        if strcmp(suvrPtid, apoePtid)
            suvrRow2apoe(end+1) = apoe_table.GENOTYPE(j);
            break
        else
            if j == apoeRow
                suvrRow2apoe(end+1) = NaN;
                disp(suvrRow2apoe(end));
            end
        end
    end
end

%%
writematrix(suvrRow2apoe,'suvrRow2apoe.csv')
% writematrix(suvrRow2apoe,'suvrRow2apoeCN.csv')

%% 利用suvr行数和apoe4等位基因个数关系将总数据/不同诊断结果数据分别保存到不同文件夹中
scandate = readtable('SuvrWithPtidScandate.csv');
% scandate = readtable('suvrCN.csv');
suvrApoe0 = scandate(1, 1:92);%存储apoe4数量为0个体的suvr
suvrApoe1 = scandate(1, 1:92);%存储apoe4数量为1个体的suvr
suvrApoe2 = scandate(1, 1:92);%存储apoe4数量为2个体的suvr
% suvrApoe0 = scandate(1, :);%存储apoe4数量为0个体的suvr
% suvrApoe1 = scandate(1, :);%存储apoe4数量为1个体的suvr
% suvrApoe2 = scandate(1, :);%存储apoe4数量为2个体的suvr
% Row2Apoe4 = readmatrix('suvrRow2apoeCN.csv');
Row2Apoe4 = readmatrix('suvrRow2apoe.csv');

for i = 1:height(Row2Apoe4)
    if Row2Apoe4(i) == 0
        suvrApoe0(end+1, :) = scandate(i,1:92);
%         suvrApoe0(end+1, :) = scandate(i,:);


    elseif Row2Apoe4(i) == 1
        suvrApoe1(end+1, :) = scandate(i,1:92);
%         suvrApoe1(end+1, :) = scandate(i,:);

    elseif Row2Apoe4(i) == 2
        suvrApoe2(end+1, :) = scandate(i,1:92);
%         suvrApoe2(end+1, :) = scandate(i,:);

    end
end
%% ！！！！！！！不同探针存储文件夹要改
writetable(suvrApoe0,'suvrApoe0.csv');
writetable(suvrApoe1,'suvrApoe1.csv');
writetable(suvrApoe2,'suvrApoe2.csv');
% writetable(suvrApoe0,'suvrCNapoe0.csv');
% writetable(suvrApoe1,'suvrCNapoe1.csv');
% writetable(suvrApoe2,'suvrCNapoe2.csv');