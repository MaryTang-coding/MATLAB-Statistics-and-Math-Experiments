% 泊松分布的模拟
close all;
clear all;
clc;

n = 20000;
U = rand(n,1);
X = zeros(n,1);
theta = 2;
K = 0:20; 
P = f(K,theta);
P(end) = P(end) + (1 - sum(P)); 
cp = cumsum(P);
for i = 1:n
    idx = find(U(i)<cp,1,'first');
    X(i) = K(idx);
end

edges = -0.5:1:20.5; 
counts = histcounts(X, edges);
empirical_pmf = counts / n;   % 计算模拟的频率
empirical_k = 0:20;           % 对应的横坐标

% 画出模拟数据的柱状图
b = bar(empirical_k, empirical_pmf, 0.6, 'FaceColor', '#7EB1D5', 'EdgeColor', 'k');
hold on;
plot(K, P, 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r', 'LineWidth', 1);
grid on;
xlabel('k (发生次数)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('P(X = k)', 'FontSize', 12, 'FontWeight', 'bold');
title(['泊松分布模拟 vs 理论 (n=', num2str(n), ', \lambda=', num2str(theta), ')'], 'FontSize', 14);
legend('模拟频率', '理论概率 (PMF)', 'Location', 'northeast', 'FontSize', 11);

% 限制 x 轴范围，因为泊松分布在尾部概率极低，看前面部分就行了
xlim([-1, 11]); 
ylim([0, max(empirical_pmf) * 1.2]); % y 轴留点余量

function y = f(k,theta) %概率密度
y = (theta.^k).*exp(-theta)./factorial(k);
end

%% 计算似然函数

% 为了看清似然函数的形状，在 0.5 到 4 之间取一系列 lambda 值
lambda_true = 2;
lambda_range = 0.5:0.01:4.0; 
log_L = zeros(size(lambda_range)); % 存储对数似然值

% 样本的均值 (泊松分布中，样本均值就是参数的最大似然估计)
sample_mean = mean(X); 
fprintf('真实参数 lambda = %d, 样本计算出的最大似然估计 = %.4f\n', lambda_true, sample_mean);

% 计算每个 lambda 对应的对数似然值
for j = 1:length(lambda_range)
    lam = lambda_range(j);
    % 对数似然公式: sum(x_i * log(lambda) - lambda - log(x_i!))
    % 由于 log(x_i!) 是个常数，不影响寻找最大值，可以省略，但这里严谨写出来
    log_L(j) = sum(X * log(lam) - lam - gammaln(X + 1));
end

figure('Color', 'w');
% 画对数似然函数曲线
plot(lambda_range, log_L, 'b-', 'LineWidth', 2);
hold on;
% 找到最大值点
[max_log_L, max_idx] = max(log_L);
lambda_hat = lambda_range(max_idx);
% 画一条参考线（真实参数 lambda = 2）
xline(lambda_true, 'k--', 'LineWidth', 1.5, 'Label', '真实 \lambda=2');
grid on;
xlabel('\lambda (参数)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('对数似然值 \ln L(\lambda)', 'FontSize', 12, 'FontWeight', 'bold');
title('泊松分布的对数似然函数', 'FontSize', 14);
legend('对数似然函数 \ln L(\lambda)', '最大似然估计 \lambda_{hat}', 'Location', 'best');