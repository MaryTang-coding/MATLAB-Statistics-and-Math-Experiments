%% 贝叶斯思考题（11.13）
% 课堂练习：验证后验均值随样本量 n 趋于无穷时的收敛情况
% 设定样本比例 p_true = 0.8
p_true = 0.8;

% 设定逐步增大的样本量 n (从 10 到 100万)
n_list = [10, 100, 1000, 10000, 100000, 1000000];

% 打印表头
fprintf('%-10s | %-10s | %-15s | %-10s\n', '样本量 n', '成功次数 k', '后验分布', '后验均值');
fprintf('--------------------------------------------------------------\n');

% 循环计算
for n = n_list
    k = round(n * p_true); % 计算对应的成功次数 k
    
    % Beta(1,1) 先验下，后验分布为 Beta(k+1, n-k+1)
    alpha_post = k + 1;
    beta_post = n - k + 1;
    
    % 计算后验均值: alpha / (alpha + beta)
    posterior_mean = alpha_post / (alpha_post + beta_post);
    
    % 打印输出
    fprintf('%-10d | %-10d | Beta(%d, %d)\t | %.6f\n', n, k, alpha_post, beta_post, posterior_mean);
end
