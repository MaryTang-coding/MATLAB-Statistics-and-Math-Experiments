%% Homework（11.4）
% 作业：作业就是用代码（类似MATLAB）模拟生成不同样本量下的指数分布数据，计算样本均值，然后画出相关统计量随样本量变化的图
theta = 1; 
n = 10:100:2*10^4; 

N = length(n); % 循环次数
Q = zeros(1, N); % 预分配 Q 数组用于存储结果

for i = 1:N
    % 生成 n(i) 个服从参数为 theta 的指数分布随机数
    X = exprnd(1/theta, n(i), 1); 

    % 计算样本均值 Z
    Z(i) = mean(X); 

    % 3. 计算 Q 值 (这是被截断的部分)
    % 假设这里计算的是样本均值与真实值的绝对误差，或者是乘以 n 后的误差
    Q(i) = (Z(i) - theta); 
    % 如果黑板上写的是 Z(i) = n(i) * mean(...)，那么 Q(i) 可能是：
    % Q(i) = (n(i) * Z(i) - theta); 
end

% 4. 画图
plot(n, Q, 'b-', 'LineWidth', 1.5);
xlabel('Sample Size (n)');
ylabel('Q (Estimation Error)');
title('Verification of Consistency');
grid on;

%% 
% =========================================================================
% 目的：使用蒙特卡洛方法估计概率 P(theta_n < theta)
% 理论背景：假设样本 X1, X2, ..., Xn 服从参数为 theta 的指数分布
% 统计量 theta_n 为样本均值 (对应黑板右下角的 T = mean(X))
% 设定 n = 9, 模拟次数 N = 2000
% =========================================================================

% 1. 参数初始化
n = 9;          % 样本量 
N = 2000;       % 模拟次数 
theta = 1;      % 真实参数值

Y = zeros(N, 1); % 存储每次模拟计算出的统计量
L = zeros(N, 1); % 存储指示变量

% 2. 模拟生成统计量
for i = 1:N
    % 生成 n 个服从参数为 theta 的指数分布随机数，并计算样本均值
    X = exprnd(theta, n, 1); 
    Y(i) = mean(X);  
end

% 3. 计算指示变量并估计概率
for i = 1:N
    if Y(i) < theta      
        L(i) = 1;         
    else
        L(i) = 0;        
    end
end

% 4. 计算最终概率
P = sum(L) / N;           

% 输出结果
fprintf('模拟次数 N = %d, 样本量 n = %d\n', N, n);
fprintf('估计的概率 P(theta_n < theta) = %.4f\n', P);