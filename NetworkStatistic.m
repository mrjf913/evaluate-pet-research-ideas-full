% 设置 CSV 文件夹路径
folderPath = 'ADBrainNetWorks';  % ← 替换为你的实际路径
filePattern = fullfile(folderPath, '*.csv');
csvFiles = dir(filePattern);

nFiles = length(csvFiles);
nROI = 90;  % 网络尺寸为 90×90

% 初始化三维数组
apoe3_mats = zeros(nROI, nROI, nFiles);

% 批量读取
for k = 1:nFiles
    fileName = fullfile(folderPath, csvFiles(k).name);
    data = readmatrix(fileName);  % 也可用 csvread() 或 dlmread()

    % 检查尺寸
    if size(data,1) ~= nROI || size(data,2) ~= nROI
        error('文件 %s 的尺寸不是 90×90', csvFiles(k).name);
    end

    % 存入三维矩阵
    apoe3_mats(:, :, k) = data;
end

fprintf('成功读取 %d 个脑网络矩阵，大小为 %d×%d×%d\n', ...
        nFiles, size(apoe3_mats));
%%
% 假设你已经加载了 MCI_mats 和 HC_mats，维度为 90×90×N

nROI = 90;
R = NaN(nROI, nROI);  % 初始化相关性矩阵

% 遍历所有连接 (i, j)，只计算上三角（对称矩阵）
for i = 1:nROI
    for j = i+1:nROI
        % 提取 MCI 群体该连接的所有值
        edge_apoe2 = squeeze(apoe2_mats(i,j,:));  % 603×1 向量
        
        % 提取 HC 群体该连接的所有值
        edge_apoe3 = squeeze(apoe3_mats(i,j,:));    % 1012×1 向量

        % 计算 Spearman 相关性（也可以换成 'Pearson'）
        [~, ~, stats] = ranksum(edge_apoe2, edge_apoe3);

        % 存储到结果矩阵
        R(i,j) = stats.zval;
        R(j,i) = stats.zval;  % 保持对称
    end
end
writematrix(R,'NetworkCorrelationZvalue_MCI-AD.csv')
% 可视化
figure;
imagesc(R); colorbar;