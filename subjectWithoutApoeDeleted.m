parentFolder ='1451_original_PET_1/ADNI';
subFolders = dir(parentFolder);
subFolders = subFolders([subFolders.isdir]); % 仅保留文件夹
subFolders = subFolders(~ismember({subFolders.name}, {'.', '..'})); % 排除 . 和 ..
subFolderNames = {subFolders.name}; % 子文件夹名称列表

disp(class(subFolderNames));

%%
%将存储被试信息的文件夹名称存储到结构体subFoldersNames中
subFoldersNames = struct();
num_old = 0;
for i = 1:10
    file_code = num2str(i);
    parentFolder = strcat('1451_original_PET_' , file_code , '/ADNI');
    label = ['folder',file_code];
    subFolders = dir(parentFolder);
    subFolders = subFolders ([subFolders.isdir]);
    subFolders = subFolders (~ismember({subFolders.name},{'.','..'}));
    subFoldersNames.(label) = {subFolders.name}; 
    num_old = num_old + size(subFoldersNames.(label),2);
end
disp(num_old);
%disp(subFoldersNames.folder1);
%disp(subFoldersNames.folder10);
%%
disp(subFoldersNames.folder1{1});%output: {'002_S_1261'}
disp(class(subFoldersNames.folder1{1}));%output:cell
disp(size(subFoldersNames.folder1,2));
%%
%循环列举：①父文件即结构体属性——i；②各个父文件夹下子文件夹名称——j；③APORES文件中PTID——k
apoeData = readtable("1451_original_APOERES_24Apr2025.csv");
disp(apoeData);
apoePtid = apoeData.PTID;
disp(apoePtid{1});
kMax = height(apoePtid);
disp(kMax);
%%
for i = 1:10
    a = num2str(i);
    parentNumber = ['folder', a];
    subjectCode = subFoldersNames.(parentNumber);
    jMax = size(subjectCode,2);
    for j = 1:jMax
        indivId = subjectCode{j};
        for k = 1:kMax
            ptidWithApoe = apoePtid{k};
            if strcmp(indivId ,ptidWithApoe)
                disp(['该个体包含apoe数据，个体ptid为：',indivId]);
                break
            else
                if k == kMax
                    fileToDelete = strcat('1451_original_PET_', a, '/ADNI/',indivId);
                    rmdir(fileToDelete,"s");
                    disp(['无APOE数据个体已删除，个体ptid为：',indivId]);
                end
            end
        end
    end
end
%%
%检查删除后的被试个体数量
subFoldersNames_new = struct();
num = 0;
for i = 1:10
    file_code = num2str(i);
    parentFolder = strcat('1451_original_PET_' , file_code , '/ADNI');
    label = ['folder_new',file_code];
    subFolders = dir(parentFolder);
    subFolders = subFolders ([subFolders.isdir]);
    subFolders = subFolders (~ismember({subFolders.name},{'.','..'}));
    subFoldersNames_new.(label) = {subFolders.name}; 
    %disp(subFoldersNames_new.(label));
    num = num + size(subFoldersNames_new.(label),2);
    disp(['目前累计剩余个体数：',num2str(num)])
end
disp(['删除无apoe数据后被试个体剩余个数：',num2str(num)]);

