DiagScandayApoe = readtable("SuvrWithIdDateDiagApoe.csv");
DiagScandayApoe = DiagScandayApoe(:, 1:4);
%%
GenderBirth = readtable("PTDEMOG_25Jul2025.csv");
GenderBirth = GenderBirth(:, [2, 8:9]);
MMSE = readtable("MMSE_25Jul2025.csv");
MMSE = MMSE(:, [2, 6, 50]);
%% 根据visdate最接近scandate选择合适的mmse
scanrow_mmse = [0;0];
scan_row = height(DiagScandayApoe);
exam_row = height(MMSE);

for i = 1:scan_row
    daydiff2mmse = [Inf;Inf];
    for j = 1:exam_row
        if strcmp(MMSE.PTID{j}, DiagScandayApoe.ptid{i})
            % 创建一个有指定列名的空数列                
            day_diff = abs(days(DiagScandayApoe{i,"scandate"} - ...
                MMSE{j,"VISDATE"})); 
            if day_diff <= min(daydiff2mmse(1,:))
                daydiff2mmse(1,end + 1) = day_diff;
                daydiff2mmse(2,end) = MMSE{j,"MMSCORE"};
            end
        end
    end
    daydiff2mmse(:,1) = [];
    fprintf('第 %d个个体扫描和诊断时间差序列\n', i);
    disp(daydiff2mmse)
    if ~isempty(daydiff2mmse)
        [MindayDiff, mmseIndex] = min(daydiff2mmse(1, :));
        scanrow_mmse(1,end+1) = i;%该个体在scan数据中的行索引
        scanrow_mmse(2,end) = daydiff2mmse(2,mmseIndex);
    else
        fprintf('第%d个个体没有诊断数据/n',i);
    end
   
end
% scanrow_diag(:,1) = [];
scanrow_mmseTransposed = transpose(scanrow_mmse);
%%
writematrix(scanrow_mmseTransposed(2:end, 2), 'SuvrRowMMSE.csv');
%% 将scanrow_mmse的第二列变成标题为"MMSE"的表格，拼到DiagScandayApoe上
mmse_matrix = readmatrix('SuvrRowMMSE.csv');
%%
DiagScandayApoe.MMSE = mmse_matrix;
%%
disp(class(GenderBirth.PTDOB{1}));
%% 把性别和年龄信息添加到DiagScandayApoe上
demo_row = height(GenderBirth);
age_matrix = [0, 0];
gender_matrix = [0, 0];

%构建和DiagScandayApoe行对应的年龄数列
for i = 1:scan_row
    disp(i);
    for j = 1:demo_row
        if strcmp(DiagScandayApoe.ptid{i}, GenderBirth.PTID{j})
            % 出生日期（字符型）
            birthStr = GenderBirth.PTDOB{j};  % 格式为 'MM/yyyy'
            % 特定计算日期（datetime 类型）
            targetDate = DiagScandayApoe.scandate(i);  
            % 将出生字符串转换为 datetime，假设该月的第一天
            birthDate = datetime(birthStr, 'InputFormat', 'MM/yyyy');
            
            % 计算年龄（以年为单位）
            age = years(targetDate - birthDate);
            age = floor(age);  % 向下取整，表示"满了多少岁"
            age_matrix(end+1) = age;
            disp(age);
            break
        end
    end
end
%%
%构建和DiagScandayApoe行对应的性别数列
for i = 1:scan_row
    disp(i);
    for j = 1:demo_row
        if strcmp(DiagScandayApoe.ptid{i}, GenderBirth.PTID{j})
            gender_matrix(end+1) = GenderBirth.PTGENDER(j);
            disp(j);
            break
        end
    end
end
%%
gender_matrix = transpose(gender_matrix);
age_matrix = transpose(age_matrix);
%% 将和DiagScandayApoe行对应的年龄和性别数列存储到文件中
writematrix(age_matrix(3:end),'SuvrRowAge.csv');
writematrix(gender_matrix(3:end),'SuvrRowGender.csv')
%% 将年龄和性别添加到表格DiagScandayApoe中
MatrixaAge = readmatrix('SuvrRowAge.csv');
MatrixGender = readmatrix('SuvrRowGender.csv');
%%
DiagScandayApoe.age = MatrixaAge;
DiagScandayApoe.gender = MatrixGender;
%%
writetable(DiagScandayApoe,'ptidSPSSageMMSE.CSV')