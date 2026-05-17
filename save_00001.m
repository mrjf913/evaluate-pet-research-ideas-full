targetDir = '3D_1';   % 例如 'C:\Data\'
fileExtension = '*.nii*';        % 所有文件，或指定后缀如 '*.txt'
excludeSuffix = '00001.nii';     % 需要保留的文件名结尾

% 获取所有文件列表
fileList = dir(fullfile(targetDir, fileExtension));

% 遍历并删除不符合条件的文件
for i = 1:length(fileList)
    fileName = fileList(i).name;
    filePath = fullfile(targetDir, fileName);
    
    % 检查文件名是否以 "00001" 结尾（包括扩展名）
    if ~endsWith(fileName, excludeSuffix)
        delete(filePath);
        fprintf('已删除: %s\n', filePath);
    else
        fprintf('已保留: %s\n', filePath);
    end
end