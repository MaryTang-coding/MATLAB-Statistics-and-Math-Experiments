%% T3
clear all;
close all;
clc;

X = [93, 75, 83, 93, 91, 85, 84, 82, 77, 76, 77, 95, 94, 89, 91, ...
    88, 86, 83, 96, 81, 79, 97, 78, 75, 67, 69, 68, 84, 83, 81, ...
    75, 66, 85, 70, 94, 84, 83, 82, 80, 78, 74, 73, 76, 70, 86, ...
    76, 90, 89, 71, 66, 86, 73, 80, 94, 79, 78, 77, 63, 53, 55];

% 统计量计算
x1 = mean(X);        % 平均值
x2 = std(X);         % 标准差
x3 = range(X);       % 极差
x4 = skewness(X);    % 偏度
x5 = kurtosis(X);    % 峰度
fprintf('均值是 %4f\n',x1);
fprintf('标准差是 %4f\n',x2);
fprintf('极差是 %4f\n',x3);
fprintf('偏度是 %4f\n',x4);
fprintf('峰度是 %4f\n',x5);

%作直方图
figure
histogram(X,30,'Normalization','count');
xlabel('值');
ylabel('频率');
title('频率直方图');
grid on

%% T4（2）
clear all;
close all;
clc;
function y = f(x)
y = exp(3.*x).*sin(2.*x);
end

%均值估计法
n = 50000; %可修改
X = unifrnd(0,2,1,n);
Y = 0;
for i = 1:n
    Y = Y+f(X(i));
end
p = 2*Y/n;
fprintf('随机点数 %d\n',n);
fprintf('均值估计法：函数在[0,2]上的积分约等于 %4f\n',p);

%随机估计法
%−305.31<=f(x)<=24.28,0=< g(x) =<335
g = @(x) f(x)+335;
x1 = unifrnd(0,2,1,n);
x2 = unifrnd(0,335,1,n);
k = sum(x2<=g(x1));
p1 = 2*335*k/n-2*335;
fprintf('随机估计法: 函数在[0,2]上的积分约等于 %4f\n', p1);