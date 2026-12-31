%% KDE(核密度估计）
%选择指数分布
close all;
clear all;
clc;

theta = 2;
n = 10000;
U = rand(n,1);
X = log(1-U)./(-theta);%模拟数据

h = 0.01;
h1 = 0.5;
%K = @(u) (abs(u)<1/2);%矩形核
K = @(u) exp(-(u.^2)/2)/sqrt(2*pi);%正态核
f = @(h,x) arrayfun(@(xi) sum(K((xi-X)/h)), x) / (n*h);%核密度
x = linspace(0,4,100);
y = theta.*(exp(-theta.*x));

figure
plot(x,f(h,x));
hold on;
plot(x,y,'r--');
hold off;
title('h=0.1的核估计');
legend('核密度函数','真实密度函数');

figure
plot(x,f(h1,x));
hold on;
plot(x,y,'r--');
hold off;
title('h=0.5的核估计');
legend('核密度函数','真实密度函数');