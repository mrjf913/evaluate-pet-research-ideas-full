% 假设已有变量 global_efficiency，大小为 [603 × 10]
% 每列对应一个稀疏度阈值

% 1. 计算均值和标准差
GE_AD2 = readmatrix("Eg_All_Thres.txt");
%%

% 假设数据已经加载为 GE_MCI 和 GE_AD，大小均为 N × 10

% --- MCI组统计量 ---
mean_AD0 = mean(GE_AD0, 1);
std_AD0 = std(GE_AD0, 0, 1);

mean_AD1 = mean(GE_AD1, 1);
std_AD1 = std(GE_AD1, 0, 1);

% --- AD组统计量 ---
mean_AD2 = mean(GE_AD2, 1);
std_AD2 = std(GE_AD2, 0, 1);
%% only diagnosis
% --- 开始绘图 ---
x = 1:10;  % 稀疏度阈值编号（或替换成实际值）

figure; hold on;

% --- 绘制 CN+MCI+AD 阴影 ---
fill([x, fliplr(x)], ...
     [mean_AD0 + 0.1*std_AD0, fliplr(mean_AD0 - 0.1*std_AD0)], ...
     	[0.8, 0.87, 1], 'EdgeColor', 'none', 'FaceAlpha', 0.8);

fill([x, fliplr(x)], ...
     [mean_AD1 + 0.1*std_AD1, fliplr(mean_AD1 - 0.1*std_AD1)], ...
     	[1, 0.85, 0.75], 'EdgeColor', 'none', 'FaceAlpha', 0.8);

fill([x, fliplr(x)], ...
     [mean_AD2 + 0.1*std_AD2, fliplr(mean_AD2 - 0.1*std_AD2)], ...
     	[1, 0.95, 0.6], 'EdgeColor', 'none', 'FaceAlpha', 0.8);

% --- 绘制CN+MCI+AD均值曲线 ---
h1 = plot(x, mean_AD0,  'r-', 'LineWidth', 1);    % CN: 绿色
h2 = plot(x, mean_AD1, 'g-', 'LineWidth', 1);   % MCI: 蓝色
h3 = plot(x, mean_AD2, 'b-', 'LineWidth', 1);    % AD: 红色

% --- 图形美化 ---
xlabel('threshold');
ylabel('Eg');
% title('MCI 与 AD 人群全局效率对比（平均 ± 标准差）');
lgd = legend([h1, h2, h3], ...
    {'HC', 'MCI', 'AD'},'NumColumns', 1, 'Location', 'best');
%lgd.Box = 'off';
grid on;
set(gca, 'FontSize', 12);
xlim([min(x) max(x)]);
%% diagnosis + apoeNum
% --- 开始绘图 ---
x = 1:10;  % 稀疏度阈值编号（或替换成实际值）

figure; hold on;


% --- 绘制 CN+MCI+AD 阴影 ---
fill([x, fliplr(x)], ...
     [mean_0 + 0.1*std_0, fliplr(mean_0 - 0.1*std_0)], ...
     	[0.8, 0.87, 1], 'EdgeColor', 'none', 'FaceAlpha', 0.3);

fill([x, fliplr(x)], ...
     [mean_1 + 0.1*std_1, fliplr(mean_1 - 0.1*std_1)], ...
     	[1, 0.85, 0.75], 'EdgeColor', 'none', 'FaceAlpha', 0.3);

fill([x, fliplr(x)], ...
     [mean_2 + 0.1*std_2, fliplr(mean_2 - 0.1*std_2)], ...
     	[1, 0.95, 0.6], 'EdgeColor', 'none', 'FaceAlpha', 0.3);

% --- 绘制 CN 阴影 ---
fill([x, fliplr(x)], ...
     [mean_CN0 + 0.1*std_CN0, fliplr(mean_CN0 - 0.1*std_CN0)], ...
     	[0.9, 0.8, 0.95], 'EdgeColor', 'none', 'FaceAlpha', 0.3);

fill([x, fliplr(x)], ...
     [mean_CN1 + 0.1*std_CN1, fliplr(mean_CN1 - 0.1*std_CN1)], ...
     	[0.85, 1, 0.75], 'EdgeColor', 'none', 'FaceAlpha', 0.3);

fill([x, fliplr(x)], ...
     [mean_CN2 + 0.1*std_CN2, fliplr(mean_CN2 - 0.1*std_CN2)], ...
     	[0.75, 0.95, 1], 'EdgeColor', 'none', 'FaceAlpha', 0.3);

% --- 绘制 MCI 阴影 ---
fill([x, fliplr(x)], ...
     [mean_MCI0 + 0.1*std_MCI0, fliplr(mean_MCI0 - 0.1*std_MCI0)], ...
     	[1, 0.8, 0.8], 'EdgeColor', 'none', 'FaceAlpha', 0.3);

fill([x, fliplr(x)], ...
     [mean_MCI1 + 0.1*std_MCI1, fliplr(mean_MCI1 - 0.1*std_MCI1)], ...
     	[0.85, 0.85, 0.85], 'EdgeColor', 'none', 'FaceAlpha', 0.3);

fill([x, fliplr(x)], ...
     [mean_MCI2 + 0.1*std_MCI2, fliplr(mean_MCI2 - 0.1*std_MCI2)], ...
     	[0.9, 0.8, 0.6], 'EdgeColor', 'none', 'FaceAlpha', 0.3);
% --- 绘制 AD 阴影 ---
fill([x, fliplr(x)], ...
     [mean_AD0 + 0.1*std_AD0, fliplr(mean_AD0 - 0.1*std_AD0)], ...
     	[0.85, 0.85, 0.65], 'EdgeColor', 'none', 'FaceAlpha', 0.3);

fill([x, fliplr(x)], ...
     [mean_AD1 + 0.1*std_AD1, fliplr(mean_AD1 - 0.1*std_AD1)], ...
     	[0.7, 0.95, 0.95], 'EdgeColor', 'none', 'FaceAlpha', 0.3);

fill([x, fliplr(x)], ...
     [mean_AD2 + 0.1*std_AD2, fliplr(mean_AD2 - 0.1*std_AD2)], ...
     	[0.95, 0.85, 0.95], 'EdgeColor', 'none', 'FaceAlpha', 0.3);


% --- 绘制CN+MCI+AD均值曲线 ---
h1 = plot(x, mean_0,  'r-', 'LineWidth', 1);    % CN: 绿色
h2 = plot(x, mean_1, 'g-', 'LineWidth', 1);   % MCI: 蓝色
h3 = plot(x, mean_2, 'b-', 'LineWidth', 1);    % AD: 红色

% --- 绘制CN均值曲线 ---
h4 = plot(x, mean_CN0, 	'r--', 'LineWidth', 1);    % CN: 绿色
h5 = plot(x, mean_CN1, 'g--', 'LineWidth', 1);   % MCI: 蓝色
h6 = plot(x, mean_CN2, 'b--', 'LineWidth', 1);    % AD: 红色

% --- 绘制MCI均值曲线 ---
h7 = plot(x, mean_MCI0, 'r:', 'LineWidth', 1);    % CN: 绿色
h8 = plot(x, mean_MCI1, 'g:', 'LineWidth', 1);   % MCI: 蓝色
h9 = plot(x, mean_MCI2, 'b:', 'LineWidth', 1);    % AD: 红色

% --- 绘制AD均值曲线 ---
h10 = plot(x, mean_AD0, 'r-.', 'LineWidth', 1);    % CN: 绿色
h11 = plot(x, mean_AD1, 'g-.', 'LineWidth', 1);   % MCI: 蓝色
h12 = plot(x, mean_AD2, 'b-.', 'LineWidth', 1);    % AD: 红色

% --- 图形美化 ---
xlabel('threshold');
ylabel('Eg');
% title('MCI 与 AD 人群全局效率对比（平均 ± 标准差）');
lgd = legend([h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12], ...
    {'apoe4(0)','apoe4(1)', 'apoe4(2)','HCapoe4(0)','HCapoe4(1)', 'HCapoe4(2)' , ...
    'MCIapoe4(0)','MCIapoe4(1)', 'MCIapoe4(2)', ...
    'ADapoe4(0)','ADapoe4(1)', 'ADapoe4(2)'},'NumColumns', 2, 'Location', 'best');
%lgd.Box = 'off';
grid on;
set(gca, 'FontSize', 12);
xlim([min(x) max(x)]);
