%5 Bootstrap法（标准正态分布的置信区间）
clear all;
close all;
clc;
%------Bootstrap函数的编写---------
function [q_lo,q_hi] = Bootstrap(x)
n = length(x);
B = zeros(n,n);
for i=1:n
    % 生成随机排列，取前n个索引
    idx = randi(length(x),1,n); %有放回抽样
    B(i,:) = x(idx);
end

%取均值的[2.5%，97.5%]为估计的95%置信区间
X_B = mean(B, 2); % 按行求均值，得到 100 个 Bootstrap 均值

% 计算 2.5% 和 97.5% 分位点
q_lo = prctile(X_B, 2.5);
q_hi = prctile(X_B, 97.5);
end

%-------主程序-----------
n = 100;
x = randn(n);
[q_lo,q_hi] = Bootstrap(x);
%计算出的置信区间
%[x-1.96*1/sqrt(n),x+1.96/sqrt(n)]
mu = mean(x);%均值
sigma = std(x);%标准差
left = mu-1.96*sigma/sqrt(n);
right = mu+1.96*sigma/sqrt(n);

%画图
figure
histogram(x, 50, 'Normalization', 'pdf');
hold on;
xline(q_lo, 'r-', 'LineWidth', 1.5);%2.5%分位点
xline(q_hi, 'r-', 'LineWidth', 1.5);%97.5%分位点
xline(left, 'b--', 'LineWidth', 1.5); %置信区间左端
xline(right, 'b--', 'LineWidth', 1.5);%置信区间右端
legend('Bootstrap均值分布', ...
       'Bootstrap 2.5%分位点', ...
       'Bootstrap 97.5%分位点', ...
       '理论置信区间左端', ...
       '理论置信区间右端', ...
       'Location', 'best');
title('Bootstrap均值分布与理论置信区间对比');
ylabel('概率密度');

%% 用Bootstrap进行假设检验(week8 作业2)
close all;
clear all;
clc;

n = 25;
X = randn(n);
%假设H0：u = u0，xita是标准差,Y~N(u,xita^2)
u = 41.25;  %利用例3的数据，用观察均值作为u的估计值
xita = 2;
Y = X*xita+u;
[q_lo,q_hi] = Bootstrap(Y);
fprintf('置信区间为 [%.4f, %.4f]\n', q_lo, q_hi);
u0 = 41; %假设u0 = 41
if u0<=q_hi && u0>=q_lo
    disp('不能否认H0');
else 
    disp('否认H0');
end
%Bootstrap方法是当39.4333<= u0 <= 41.3654时候不能否认H0，否则H0不成立
%假设检验法是当40.466<= u0 <= 42.034时不能否定H0，否则H0不成立

%% 重新设计Bootstrap利用到u0进行假设检验(week8 作业3)
close all;
clear all;
clc;

function [q_lo,q_hi] = Bootstrap_new(n,u0,xita)
x = randn(n);
y = x*xita+u0;
B = zeros(n,n);
for i=1:n
    % 生成随机排列，取前n个索引
    idx = randi(length(y),1,n); %有放回抽样
    B(i,:) = y(idx);
end

%取均值的[2.5%，97.5%]为估计的95%置信区间
Y_B = mean(B, 2); % 按行求均值，得到 100 个 Bootstrap 均值

% 计算 2.5% 和 97.5% 分位点
q_lo = prctile(Y_B, 2.5);
q_hi = prctile(Y_B, 97.5);

if u0<=q_hi && u0>=q_lo
    disp('不能否认H0');
else 
    disp('否认H0');
end

end

u0 = 41;
xita = 2;
n = 25;
[q_lo,q_hi] = Bootstrap_new(n,u0,xita);