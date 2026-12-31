%% 模拟后验分布的直方图、均值、置信区间
close all;
clear all;
clc;

L = @(t) t.^7 .* (1-t).^3;%似然函数(10次试验7次成功）
Theta = [0.65, 1/2, 0.9]; 
prior = [1/3, 1/3, 1/3]; % 先验分布

n = 2000; % 模拟次数
samples = zeros(n, 1);
count = 0; % 记录接受的次数

while count < n
    % 随机生成候选 theta (从三个值中随机等概率选一个)
    idx = randi(3); 
    theta_1 = Theta(idx);
    
    % 生成均匀分布 V
    V = rand();
    
    % 判断是否接受 (注意这里加入了先验 prior)
    % 黑板上定理里的分子是 pi(theta)*L(theta)，分母是常数 M (或比例)
    accept_ratio = (prior(idx) * L(theta_1)) / (max(prior .* L(Theta)));
    
    if V <= accept_ratio
        count = count + 1;
        samples(count) = theta_1; % 记录被接受的 theta
    end
end


% 画直方图
figure;
histogram(samples, 'Normalization','probability');
title('后验分布直方图');
xlabel('\theta'); ylabel('概率');

% 均值与 95% 置信区间（这里用分位数）
m = mean(samples);
ci = quantile(samples, [0.025 0.975]);
fprintf('后验均值 = %.4f\n', m);
fprintf('95%% 置信区间 = [%.4f, %.4f]\n', ci(1), ci(2));