% 假设你的矩阵叫 M，大小是30x30
M = readmatrix('PvalueHaveAndNotTtest.csv');  % 这里随便生成一个30x30矩阵作为示例

% 创建一个逻辑矩阵，标记小于0.05的位置
mask = abs(M) < 0.05;

% 绘图
figure;
hold on;

% 绘制30x30的白色背景方格（全白）
for row = 1:30
    for col = 1:30
        rectangle('Position',[col-1, 30-row, 1, 1],'FaceColor','w','EdgeColor','k');
    end
end

% 在小于0.05的位置上绘制蓝色方格
for row = 1:30
    for col = 1:30
        if mask(row, col)
            rectangle('Position',[col-1, 30-row, 1, 1],'FaceColor','b','EdgeColor','k');
        end
    end
end

axis equal;
xlim([0 30]);
ylim([0 30]);
set(gca, 'XTick', 0:30, 'YTick', 0:30);
grid on;

% 添加图例
% 创建两个图例的补丁对象，分别对应蓝色和白色
hBlue = patch(NaN, NaN, 'b');
hWhite = patch(NaN, NaN, 'w', 'EdgeColor', 'k');

legend([hBlue, hWhite], {'p < 0.05', 'p \geq 0.05'}, 'Location', 'eastoutside');
hold off;
