%% T8
clear all
clc

% 设定截断区间的上限
N = 4; % N 根据给定的截断条件选择

% 使用 quad 函数计算积分
z = quad(@(x)exp(-x.^2)./x, 1, N, 1e-7);

% 显示结果
disp(['数值积分结果 z = ', num2str(z)]);

%% T10
clear all
clc

% 给定的x, y1, y2数据
x = [0,3,5,7,9,11,12,13,14,15];  % x数据
y1 = [0,1.8,2.2,2.7,3.0,3.1,2.9,2.5,2.0,1.6];  % 上边界 y1
y2 = [0,1.2,1.7,2.0,2.1,2.0,1.8,1.2,1.0,1.6];  % 下边界 y2

% 生成节点：从0到15，步长0.1
x0 = 0:0.1:15;

% 分段线性插值
y11 = interp1(x, y1, x0, 'linear');
y22 = interp1(x, y2, x0, 'linear');

% 显示插值结果（三列：x, y1, y2）
disp([x0(:), y11(:), y22(:)]);

%% 画图
figure

%先填充两曲线之间的区域
fill([x0, fliplr(x0)], [y11, fliplr(y22)], ...
    [0.85 0.92 1], ...      % 填充颜色（浅蓝）
    'EdgeColor', 'none', ...% 不要边框
    'FaceAlpha', 0.5);      % 半透明
hold on;

%再画两条曲线
plot(x0, y11, 'b-', 'LineWidth', 1.5);   % 蓝色实线
hold on;                                 % 保持当前图像，以便叠加第二条曲线
plot(x0, y22, 'r--', 'LineWidth', 1.5);  % 红色虚线
hold off

%美化
xlabel('x');
ylabel('y');
title('两曲线之间的填充区域');
legend('曲线面积', '上边界 y1', '下边界 y2', 'Location', 'best');
grid on;

%% 求面积
% 使用梯形法求积分
z1 = trapz(x0,y11);
z2 = trapz(x0,y22);
z = z1-z2;
disp(['数值积分结果 z = ', num2str(z)]);