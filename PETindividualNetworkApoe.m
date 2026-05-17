% individual PET netork
%%
% AD组
clc;
clear;
%!!!!!!!!amy改成其他探针
data_cn = readtable("suvrCN.csv");%apoe中cn、mci、ad分别是0 、1 、2
data_apoe0 = readtable("suvrCNApoe2.csv");
data_apoe1 = readtable("suvrMCIApoe2.csv"); 
data_apoe2 = readtable("suvrADApoe2.csv"); 
%%
% 不同类型脑网络对应的列索引
column_array = 3:92; 

% 不同脑网络、病程对应的suvr矩阵
cn = data_cn(:,column_array);

apoe0 = data_apoe0(:,column_array);

apoe1 = data_apoe1(:, column_array);

apoe2 = data_apoe2(:, column_array);
%% 将表格转换为数组
cnMatrix = table2array(cn);
apoe0Matrix = table2array(apoe0);
apoe1Matrix = table2array(apoe1);
apoe2Matrix = table2array(apoe2);
%%
HCmatrix = cnMatrix;

[row_HC, col_AD] = size(HCmatrix);%计算个体数（行数）和脑区数（列数）
[row_apoe0, col_0] = size(apoe0Matrix);
[row_apoe1, col_1] = size(apoe1Matrix);
[row_apoe2, col_2] = size(apoe2Matrix);
 
%%
Xnc=mean(HCmatrix);%正常人各脑区SUVR的均值：说明HC中每一行为不同健康个体，每
                   % 一列为不同脑区
si=std(HCmatrix);%求每一列的SUVR的标准差
Mnc=corrcoef(HCmatrix);%求健康组各列（即，各脑区，第i列就是第i个脑区）之间的相关系数，即脑网络矩阵
%%
for i=1:col_AD%有col_AD个脑区
    for j=1:col_AD
        sp(i,j)=sqrt((si(i).*si(i)+si(j).*si(j))./2);%计算混合标准差sp
        
        %计算效应量ESD
        HCESD(:,i,j)=abs((apoe0Matrix(:,i)-Xnc(i))-(apoe0Matrix(:,j)-Xnc(j)))./sp(i,j);
       % HCmatrix(:,i)是不同个体同一脑区的SUVR值，HCmatrix第i列
       % 的每个元素都减去Xnc（i）
        MCIESD(:,i,j)=abs((apoe1Matrix(:,i)-Xnc(i))-(apoe1Matrix(:,j)-Xnc(j)))./sp(i,j);
        ADESD(:,i,j)=abs((apoe2Matrix(:,i)-Xnc(i))-(apoe2Matrix(:,j)-Xnc(j)))./sp(i,j);

        %计算相关系数
        HCR(:,i,j)=(exp(2*HCESD(:,i,j))-1)./(exp(2*HCESD(:,i,j))+1);
        MCIR(:,i,j)=(exp(2*MCIESD(:,i,j))-1)./(exp(2*MCIESD(:,i,j))+1);
        ADR(:,i,j)=(exp(2*ADESD(:,i,j))-1)./(exp(2*ADESD(:,i,j))+1);
        
         %计算个体脑网络，矩阵第一个元素代表个体序号
        HCM(:,i,j)=(1-HCR(:,i,j)).*Mnc(i,j);%第一维度：个体索引 第二、三维度：
                                            %脑区索引       
        MCIM(:,i,j)=(1-MCIR(:,i,j)).*Mnc(i,j);
        ADM(:,i,j)=(1-ADR(:,i,j)).*Mnc(i,j);
    end
end
n1=size(HCM);
%得到HCM矩阵三个维度的元素数量，其中第一个维度代表个体数，第二、三个维度代表脑区数
n2=size(MCIM);
n3=size(ADM);
%%
%正常人个体脑网络
outputFolder = 'BrainNetWorksNewApoe2CN';
if ~exist(outputFolder, 'dir')
    mkdir(outputFolder);
end
%%
for i=1:n1(1)
   num = num2str(i);
   ptid = string(data_apoe0.ptid{i});
   scandate = string(data_apoe0.scandate(i));
   scandate_clean = replace(scandate, "/", "");
   file = strcat(outputFolder , '/ ' , ptid , '_' , scandate_clean , '_',num, '.csv');%tau SN

   %!!!!!!!
   %脑网络存储路径和文件名

   matrix1(1:n1(2),1:n1(2))=HCM(i,:,:);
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
%    clear matrix;
end
%%
%正常人个体脑网络
outputFolder2 = 'BrainNetWorksApoe2MCI';
if ~exist(outputFolder2, 'dir')
    mkdir(outputFolder2);
end
%%
for i=1:n2(1)
   num = num2str(i);
   ptid = string(data_apoe1.ptid{i});
   scandate = string(data_apoe1.scandate(i));
   scandate_clean = replace(scandate, "/", "");
   file = strcat(outputFolder2 , '/ ' , ptid , '_' , scandate_clean , '_', num, '.csv');%tau SN

   %!!!!!!!
   %脑网络存储路径和文件名

   matrix2(1:n2(2),1:n2(2))=MCIM(i,:,:);
   %矩阵存储了第i个个体的脑网络
  for j=1:n2(2)
      matrix2(j,j)=0;%将矩阵对角元素赋值为0
  end
  try
    writematrix(matrix2, file);
    fprintf('写入成功：%s\n', file);
  catch ME
    warning('写入失败：%s\n错误信息：%s', file, ME.message);
  end
%    clear matrix;
end
%%
%正常人个体脑网络
outputFolder3 = 'BrainNetWorksApoe2AD';
if ~exist(outputFolder3, 'dir')
    mkdir(outputFolder3);
end
%%
for i=1:n3(1)
   num = num2str(i);
   ptid = string(data_apoe2.ptid{i});
   scandate = string(data_apoe2.scandate(i));
   scandate_clean = replace(scandate, "/", "");
   file = strcat(outputFolder3 , '/ ' , ptid , '_' , scandate_clean , '_', num, '.csv');

   matrix3(1:n3(2),1:n3(2))=ADM(i,:,:);
   %矩阵存储了第i个个体的脑网络
  for j=1:n3(2)
      matrix3(j,j)=0;%将矩阵对角元素赋值为0
  end
  try
    writematrix(matrix3, file);
    fprintf('写入成功：%s\n', file);
  catch ME
    warning('写入失败：%s\n错误信息：%s', file, ME.message);
  end
%    clear matrix;
end