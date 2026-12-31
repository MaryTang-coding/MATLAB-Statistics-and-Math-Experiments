% 清除环境变量和命令行
clear; clc; close all;

%% 1. 参数设置
theta_true = 10; % 真实参数 theta (代表指数分布的均值)
n = 5;           % 样本容量 (样本量较小，偏态更明显)
N_sim = 1e6;     % 蒙特卡洛模拟次数 (用于验证)

%% 2. 理论计算验证
% 当 X ~ Exp(mean=theta) 时，样本均值 X_bar 服从 Gamma 分布
% 形状参数 shape = n, 尺度参数 scale = theta/n
% 此时 P(X_bar < theta) 等价于 Gamma(n, 1) 分布在 x = n 处的累积分布函数
p_theory = gamcdf(n, n, 1); 

fprintf('--- 理论计算 ---\n');
fprintf('样本均值 E(X_bar) = %g (等于 theta，无偏)\n', theta_true);
fprintf('P(X_bar < theta)  = %.4f\n', p_theory);
fprintf('结论：P(X_bar < theta) 不等于 0.5，验证了黑板上的不等式。\n\n');

%% 3. 蒙特卡洛模拟 (通过生成随机数来模拟)
% 生成 N_sim 组，每组 n 个样本的指数分布随机数
samples = exprnd(theta_true, n, N_sim); 
X_bar_samples = mean(samples, 1); % 计算每组样本的均值

% 模拟计算 P(X_bar < theta)
p_sim = sum(X_bar_samples < theta_true) / N_sim;

fprintf('--- 蒙特卡洛模拟 ---\n');
fprintf('模拟得到的 P(X_bar < theta) 约为: %.4f\n\n', p_sim);

%% 4. 绘制概率密度函数 (PDF) 曲线
figure('Color','w');
% 绘制模拟得到的 X_bar 的直方图(频率分布)
histogram(X_bar_samples, 100, 'Normalization', 'pdf', 'EdgeColor', 'none', 'FaceColor', [0.7 0.7 0.7]);
hold on;

% 绘制理论的 Gamma 分布密度曲线
x_val = linspace(0, 30, 1000);
y_val = gampdf(x_val, n, theta_true/n);
plot(x_val, y_val, 'b-', 'LineWidth', 2);

% 画出 theta 的分界线
yl = ylim;
plot([theta_true theta_true], [0 yl(2)], 'r--', 'LineWidth', 2);

% 图形修饰
title('样本均值 \bar{X} 的分布 (右偏)');
xlabel('估计值 \hat{\theta} = \bar{X}');
ylabel('概率密度');
legend('模拟数据分布', '理论 Gamma PDF', '真实 \theta', 'Location', 'northeast');
grid on;
xlim([0 30]);