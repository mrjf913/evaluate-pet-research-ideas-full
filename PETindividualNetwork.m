% individual PET netork
%%
% AD组
clc;
clear;
%!!!!!!!!amy改成其他探针
% data_cn = readmatrix("amy\cn_suvr.csv");
% data_mci = readmatrix("amy\mci_suvr.csv");
% data_ad = readmatrix("amy\ad_suvr.csv"); %Aβ
data_cn = readmatrix("tau68\cn_suvr.csv");
data_mci = readmatrix("tau68\mci_suvr.csv");
data_ad = readmatrix("tau68\ad_suvr.csv"); %tau

% 不同类型脑网络对应的列索引
column_default = [2:9, 19:26]; %默认网络 前左后右
column_control = [16:18, 33:35]; %中央执行控制网络
column_salience = [10:15, 27:32]; %突显网络

% 不同脑网络、病程对应的suvr矩阵
cn_default1 = data_cn(:,column_default);
cn_control1 = data_cn(:,column_control);
cn_salience1 = data_cn(:,column_salience);

mci_default1 = data_mci(:,column_default);
mci_control1 = data_mci(:,column_control);
mci_salience1 = data_mci(:,column_salience);

ad_default1 = data_ad(:, column_default);
ad_control1 = data_ad(:,column_control);
ad_salience1 = data_ad(:,column_salience);

%将SUVR值出现NAN的行都删除
cn_default = cn_default1(~any(isnan(cn_default1), 2), :);
cn_control = cn_control1(~any(isnan(cn_control1), 2), :);
cn_salience = cn_salience1(~any(isnan(cn_salience1), 2), :);

mci_default = mci_default1(~any(isnan(mci_default1), 2), :);
mci_control = mci_control1(~any(isnan(mci_control1), 2), :);
mci_salience = mci_salience1(~any(isnan(mci_salience1), 2), :);

ad_default = ad_default1(~any(isnan(ad_default1), 2), :);
ad_control = ad_control1(~any(isnan(ad_control1), 2), :);
ad_salience = ad_salience1(~any(isnan(ad_salience1), 2), :);

% individual PET network method
% f1='G:\hc.csv';
% f2='G:\mci.csv';
% f3='G:\ad.csv';
% HC1=csvread(f1);
% MCI1=csvread(f2);
% AD1=csvread(f3);
%默认网络
%!!!!!!!!!!!网络不同，等号右边的变量会变
% HCmatrix = cn_default;%!!!!!!!! DMN
% MCImatrix = mci_default;
% ADmatrix = ad_default;
HCmatrix = cn_salience;%!!!!!!!!  SN网络
MCImatrix = mci_salience;
ADmatrix = ad_salience;
% HCmatrix = cn_control;%!!!!!!!!!  CEN网络
% MCImatrix = mci_control;
% ADmatrix = ad_control;

[row_HC, col_HC] = size(HCmatrix);%计算个体数（行数）和脑区数（列数）
[row_AD, col_AD] = size(ADmatrix);
[row_MCI, col_MCI] = size(MCImatrix);
disp(col_AD)%脑区数 
disp(row_AD)%AD组个体数 
disp(row_HC)%CN组个体数 
disp(row_MCI)%MCI组个体数 
%%
Xnc=mean(HCmatrix);%正常人各脑区SUVR的均值：说明HC中每一行为不同健康个体，每
                   % 一列为不同脑区
si=std(HCmatrix);%求每一列的SUVR的标准差
Mnc=corrcoef(HCmatrix);%求健康组各列（即，各脑区，第i列就是第i个脑区）之间的相关系数，即脑网络矩阵
disp('均值')
disp(Xnc)%控制组各脑区SUVR均值
disp('标准差')
disp(si)%控制组各脑区标准差
disp('健康组脑网络')
disp(Mnc)%控制组各脑区相关系数
%%
for i=1:col_AD%有col_AD个脑区
    for j=1:col_AD
        sp(i,j)=sqrt((si(i).*si(i)+si(j).*si(j))./2);%计算混合标准差sp
        
        %计算效应量ESD
        HCESD(:,i,j)=abs((HCmatrix(:,i)-Xnc(i))-(HCmatrix(:,j)-Xnc(j)))./sp(i,j);
       % HCmatrix(:,i)是不同个体同一脑区的SUVR值，HCmatrix第i列
       % 的每个元素都减去Xnc（i）
        MCIESD(:,i,j)=abs((MCImatrix(:,i)-Xnc(i))-(MCImatrix(:,j)-Xnc(j)))./sp(i,j);
        ADESD(:,i,j)=abs((ADmatrix(:,i)-Xnc(i))-(ADmatrix(:,j)-Xnc(j)))./sp(i,j);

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
disp('cn个体脑网络维度')
disp(n1)
disp('mci个体的脑网络维度')
disp(n2)
disp('ad个体脑网络维度')
disp(n3)
%%
%正常人个体脑网络
for i=1:n1(1)
   num=num2str(i);%将数字转化为字符串，i代表第i个被试个体

   %!!!!!!!存储文件夹更换探针名
%    file1=strcat('amy_network\DMN\control',num,'.csv');%Aβ DMN 
%    file1=strcat('amy_network\SN\control',num,'.csv');%Aβ SN
%    file1=strcat('amy_network\CEN\control',num,'.csv');%Aβ CEN
%    file1=strcat('tau_network\DMN\control',num,'.csv');%tau DMN
   file1=strcat('tau_network\SN\control',num,'.csv');%tau SN
%    file1=strcat('tau_network\CEN\control',num,'.csv');%tau CEN

   %!!!!!!!
   %脑网络存储路径和文件名

   matrix1(1:n1(2),1:n1(2))=HCM(i,:,:);
   %矩阵存储了第i个个体的脑网络
  for j=1:n1(2)
      matrix1(j,j)=0;%将矩阵对角元素赋值为0
  end
   writematrix(matrix1,file1);%将名为'matrix'的matlab变量以csv格式存储到file1中
%    clear matrix;
end
%%
%MCI个体脑网络
for i=1:n2(1)
   num=num2str(i);

   %!!!!!!!!不同探针存储文件夹不同
%    file2=strcat('amy_network\DMN\mci',num,'.csv');%Aβ DMN
%    file2=strcat('amy_network\SN\mci',num,'.csv');%Aβ SN
%    file2=strcat('amy_network\CEN\mci',num,'.csv');%Aβ CEN
%    file2=strcat('tau_network\DMN\mci',num,'.csv');%tau DMN
   file2=strcat('tau_network\SN\mci',num,'.csv');%tau SN
%    file2=strcat('tau_network\CEN\mci',num,'.csv');%tau CEN

   %!!!!!!!!

   matrix2(1:n2(2),1:n2(2))=MCIM(i,:,:);
     for j=1:n2(2)
      matrix2(j,j)=0;
     end
   writematrix(matrix2,file2);
end
%%
%AD个体脑网络
 for i=1:n3(1)
   num=num2str(i);

   %!!!!!!!!!不同探针存储文件夹不同
%    file3=strcat('amy_network\DMN\ad',num,'.csv');
%    file3=strcat('amy_network\SN\ad',num,'.csv');%Aβ SN
%    file3=strcat('amy_network\CEN\ad',num,'.csv');%Aβ CEN
%    file3=strcat('tau_network\DMN\ad',num,'.csv');%tau DMN
   file3=strcat('tau_network\SN\ad',num,'.csv');%tau SN
%    file3=strcat('tau_network\CEN\ad',num,'.csv');%tau CEN
   %!!!!!!!!!

   matrix3(1:n3(2),1:n3(2))=ADM(i,:,:);
     for j=1:n3(2)
      matrix3(j,j)=0;
     end
   writematrix(matrix3,file3);
 end