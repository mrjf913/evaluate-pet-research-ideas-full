% 设置路径
csv_folder = 'MutipleVisitorsData';       % 输入csv路径
% output_folder = 'DifferDiagNetwork'; % 输出路径

% 获取所有csv文件
files = dir(fullfile(csv_folder, '*.csv'));
%%
differ_num = 0;
for i = 1:length(files)
    filename = files(i).name;
    filepath = fullfile(csv_folder, filename);
    
    % 提取 ptid
    [~, ptid, ~] = fileparts(filename);
    
    % 读取数据
    data = readtable(filepath);
    
    % 判断是否包含 diagnosis 列
    if ~any(strcmp(data.Properties.VariableNames, 'Diagnosis'))
        continue;
    end

    % 检查诊断是否变化
    if length(unique(data.Diagnosis)) < 2
        continue;
    end
    
    differ_num = differ_num + 1;%有89个病程变化的
    suvr = table2array(data(:, 5:94));  % 直接取第5到94列为脑区suvr
   
    n = size(suvr, 1);  % suvr 的行数
    HCESD = zeros(n, size(suvr,2), size(suvr,2));  % 每次都重建合适维度
    HCR = zeros(n, size(suvr,2), size(suvr,2));  % 每次都重建合适维度
    HCM = zeros(n, size(suvr,2), size(suvr,2));  % 每次都重建合适维度
    sp = zeros(size(suvr,2), size(suvr,2));

    % 计算脑网络     
    for k=1:90%有col_AD个脑区
        for j=1:90
            sp(k,j)=sqrt((si(k).*si(k)+si(j).*si(j))./2);%计算混合标准差sp
            

            %计算效应量ESD
            HCESD(:,k,j)=abs((suvr(:,k)-Xnc(k))-(suvr(:,j)-Xnc(j)))./sp(k,j);
           % HCmatrix(:,i)是不同个体同一脑区的SUVR值，HCmatrix第i列
           % 的每个元素都减去Xnc（i）
%             MCIESD(:,k,j)=abs((apoe1Matrix(:,k)-Xnc(k))-(apoe1Matrix(:,j)-Xnc(j)))./sp(k,j);
%             ADESD(:,k,j)=abs((apoe2Matrix(:,k)-Xnc(k))-(apoe2Matrix(:,j)-Xnc(j)))./sp(k,j);
    
            %计算相关系数
            HCR(:,k,j)=(exp(2*HCESD(:,k,j))-1)./(exp(2*HCESD(:,k,j))+1);
%             MCIR(:,k,j)=(exp(2*MCIESD(:,k,j))-1)./(exp(2*MCIESD(:,k,j))+1);
%             ADR(:,k,j)=(exp(2*ADESD(:,k,j))-1)./(exp(2*ADESD(:,k,j))+1);
            
             %计算个体脑网络，矩阵第一个元素代表个体序号
            HCM(:,k,j)=(1-HCR(:,k,j)).*Mnc(k,j);%第一维度：个体索引 第二、三维度：
                                                %脑区索引       
%             MCIM(:,k,j)=(1-MCIR(:,k,j)).*Mnc(k,j);
%             ADM(:,k,j)=(1-ADR(:,k,j)).*Mnc(k,j);
        end
    end
    n1=size(HCM);
    %得到HCM矩阵三个维度的元素数量，其中第一个维度代表个体数，第二、三个维度代表脑区数
%     n2=size(MCIM);
%     n3=size(ADM);
    %正常人个体脑网络
    ptid = string(data.ptid(1))
    apoe4 = string(data.Apoe4Counts(1));
    outputFolder = strcat('DifferDiagNetwork/',ptid,'_', apoe4);
    if ~exist(outputFolder, 'dir')
        mkdir(outputFolder);
    end

    for a=1:n1(1)
       num = num2str(a);
       diag = string(data.Diagnosis(a));
       scandate = string(data.scandate(a));
       scandate_clean = replace(scandate, "/", "");
       file = strcat(outputFolder , '/ ' , ptid , '_', apoe4, '-' , scandate_clean ,'_', diag, '_',num, '.csv');%tau SN
    
       %!!!!!!!
       %脑网络存储路径和文件名
    
       matrix1(1:n1(2),1:n1(2))=HCM(a,:,:);
       %矩阵存储了第i个个体的脑网络
      for j=1:n1(2)
          matrix1(j,j)=0;%将矩阵对角元素赋值为0
      end

      try
        writematrix(matrix1, file);
        fprintf('写入成功：%s\n', file);
      catch ME
        warning('写入失败：%s\n错误信息：%s', file, ME.message);
      end
    end
end

%%
load('FourMetricsGretna.mat');