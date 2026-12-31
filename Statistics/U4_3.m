%% 用Bootstrap模拟卡方分布
close all;
clear all;
clc;

function X_Boot = Bootstrap_kafang(P, B0) % X_Boot 是第97%个数和第98%个数的和/2
    n = length(P);      
    B = zeros(1, B0);    % 用于存储 B0 次模拟的卡方统计量
    cum_P = cumsum(P);   %cum_P = [p1,p1+p2,p1+p2+p3,....],p = [p1,p2,p3,...]

    for b = 1:B0
        U = rand(1, n); 
        counts = zeros(1, n);%初始化，每个区间点数为0
        for i = 1:n
            idx = find(U(i) <= cum_P, 1, 'first');% 判断随机数落在第idx个区间
            counts(idx) = counts(idx) + 1; %第idx个区间点数+1
        end
        % 计算当前的卡方统计量
        expected = n * P; % 期望值
        chi2_val = sum((counts - expected).^2 ./ expected);
        B(b) = chi2_val;
    end

    % 排序并取 97% 和 98% 位置的数
    sorted_B = sort(B); % 从小到大排序
    idx_97 = round(B0 * 0.97);% 计算 97% 和 98% 对应的索引位置
    idx_98 = round(B0 * 0.98);
    X_Boot = (sorted_B(idx_97) + sorted_B(idx_98)) / 2; 
end

% 主程序
P = [1/4, 1/4, 1/4, 1/4];
B0 = 1000; 
X_Boot = Bootstrap_kafang(P, B0);

% 计算观测值的 Xn^2
p_hat = [18/100, 22/100, 27/100, 33/100]; % 观测频率
P_theory = [1/4, 1/4, 1/4, 1/4];          % 理论概率
n_sample = 100;                           % 样本总量

% 计算的观测卡方值
Xn2 = n_sample * sum( (p_hat - P_theory).^2 ./ P_theory );
%自由度为99的卡方分布在0.05的值
X1 = 1123.225; 

% 打印结果
fprintf('观测得到的卡方值 Xn^2 = %f\n', Xn2);
fprintf('Bootstrap 模拟得到的临界值 X_Boot = %f\n', X_Boot);

% 对比 Xn2 和 X_Boot
if Xn2 > X_Boot
    disp('Bootstrap法：拒绝H0');
else
    disp('Bootstrap法：不能拒绝H0');
end
if Xn2 > X1
    disp('卡方分布法：拒绝H0');
else
    disp('卡方分布法：不能拒绝H0');
end

%% 成绩提高与是否参加培训 独立性判断(卡方分布法)
close all;
clear all;
clc;

O = [30,10;20,40]; %观测值
E = [20,20;30,30];%按公式计算
X1 = 0;%卡方值
for i = 1: 2
    for j = 1:2
        X1 = X1+(O(i,j)-E(i,j)).^2/E(i,j);
    end
end
X_kafang = 3.841;%自由度为1的卡方分布在0.05的值约等于3.841
fprintf('卡方值为 %.6f\n',X1);
if X1 > X_kafang
    disp('成绩提高与是否参加培训 不独立');
else 
    disp('成绩提高与是否参加培训 独立');
end

%% 成绩提高与是否参加培训 独立性判断(Bootstrap法)
close all;
clear all;
clc;

function [q_lo, q_hi] = Bootstrap_Independent(n, a, c1, B0)
% n   : 样本量
% a   : 成绩提高的比例（X <= a 视为提高）
% c1  : 参加培训的比例（Y <= c1 视为参加）
% B0  : bootstrap 次数

B = zeros(1, B0);  

for i = 1:B0
    count = zeros(1, 4);
    X = rand(n, 1);
    Y = rand(n, 1);
    for j = 1:n
        if X(j) <= a && Y(j) <= c1
            count(1) = count(1) + 1;
        elseif X(j) > a && Y(j) <= c1
            count(2) = count(2) + 1;
        elseif X(j) <= a && Y(j) > c1
            count(3) = count(3) + 1;
        else
            count(4) = count(4) + 1;
        end
    end
    observed = [count(1), count(2);
                count(3), count(4)];
    % 计算卡方值
    row_sum = sum(observed, 2);
    col_sum = sum(observed, 1);
    expected = row_sum * col_sum / n;
    chi2_val = sum(sum((observed - expected).^2 ./ expected));
    B(i) = chi2_val;
end

q_lo = prctile(B, 2.5);
q_hi = prctile(B, 97.5);
end

%主程序
O = [30,10;20,40]; %观测值
E = [20,20;30,30];%按公式计算
X1 = 0;%卡方值
for i = 1: 2
    for j = 1:2
        X1 = X1+(O(i,j)-E(i,j)).^2/E(i,j);
    end
end
n = 100;
a = 0.5;
c1 = 0.4;
B0 = 1000;
[q_lo,q_hi] = Bootstrap_Independent(n, a, c1, B0);
fprintf('第2.5%%分位点为 %.6f,第97.5%%分位点为 %.6f \n',q_lo,q_hi);
fprintf('卡方值为 %.6f\n',X1);
if X1>=q_lo && X1<=q_hi
    disp('成绩提高与是否参加培训 独立')
else
    disp('成绩提高与是否参加培训 不独立');
end