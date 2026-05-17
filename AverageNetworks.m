% 设置包含 CSV 文件的文件夹路径
folderPath = 'your_folder_path_here';  % 替换为你的实际路径
filePattern = fullfile(folderPath, '*.csv');
csvFiles = dir(filePattern);

% 初始化总和矩阵和计数器
sumMatrix = zeros(90, 90);
fileCount = 0;

% 遍历所有 CSV 文件
for k = 1:length(csvFiles)
    fileName = fullfile(folderPath, csvFiles(k).name);
    
    % 读取当前矩阵
    data = readmatrix(fileName);
    
    % 检查尺寸
    if size(data,1) == 90 && size(data,2) == 90
        sumMatrix = sumMatrix + data;
        fileCount = fileCount + 1;
    else
        warning('文件 %s 的尺寸不是 90×90，跳过处理。', csvFiles(k).name);
    end
end

% 计算平均矩阵
if fileCount > 0
    meanMatrix = sumMatrix / fileCount;
    
    % 保存平均矩阵为 CSV 文件
    writematrix(meanMatrix, fullfile(folderPath, 'mean_matrix.csv'));
    fprintf('平均矩阵已保存，总共处理了 %d 个文件。\n', fileCount);
else
    error('没有找到有效的 90×90 的矩阵文件。');
end
