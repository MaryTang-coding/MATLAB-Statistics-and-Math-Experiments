% 一、随机变量的模拟

%% 均匀分布 U[0,1] 的随机样本与直方图
close all;
clear all;
clc;

function y = U1(x)
y = (x >= 0 & x <= 1); % 如果x满足，放回1;否则返回0
end

n = 10000;
X = rand(n);
X1 = linspace(-0.1,1.1,100);
Y = U1(X1);
figure
histogram(X,20,'Normalization','pdf');
hold on;
plot(X1,Y,'r--');
title('均匀分布的直方图');
xlabel('x轴');
ylabel('y轴');
grid on;

%% U[a,b]的随机模拟
close all;
clear all;
clc;

function y = U2(x,a,b)
y = (x >= a & x <= b)/(b-a); 
end

n = 10000;
a = 2;
b = 5;
X = a+(b-a)*rand(n,1);
X1 = linspace(1.9,5.1,100);
Y = U2(X1,a,b);
figure
histogram(X,20,'Normalization','pdf');
hold on;
plot(X1,Y,'r--');
title('均匀分布的直方图');
xlabel('x轴');
ylabel('y轴');
grid on;

%% 指数分布的数据与直方图
close all;
clear all;
clc;

function y = Exp(x,sita)
y = sita * exp(-sita*x);
end
n = 20000;
sita = 0.5;
X = exprnd(1/sita,n,1);
X1 = linspace(0,max(X),100);
Y = Exp(X1,sita);
figure
histogram(X,50,'Normalization','pdf');
hold on;
plot(X1,Y,'r--');
grid on;
title('指数分布');
xlabel('x轴');
ylabel('概率密度');
legend('直方图','密度函数');

%% 二项分布的的数据与直方图
m = 20000;
n = 100; % X~B(n,q)
q = 0.4;
X = binornd(n, q, m,1); 
figure
histogram(X,20,'Normalization','count');
title('二项分布');
xlabel('x轴');
ylabel('频数');
grid on;
%% 正态分布的数据与直方图,X~N(0,1),Y~N(u,xita)
close all;
clear all;
clc;
function y = Zhengtai(x,u,xita)
y = exp(-(x-u).^2./(2*xita^2))./(sqrt(2*pi)*xita);
end

n = 20000;
U11 = rand(n,1);
U22 = rand(n,1);
X = sqrt(-2*log(U11)).*cos(2*pi*U22);
X1 = linspace(-4,4,100);
N1 = Zhengtai(X1,0,1);
u = 2;
xita = 1.2;
Y = u + xita*X;
Y1 = linspace(-4,4,100);
N2 = Zhengtai(Y1,u,xita);
figure
histogram(X,20,'Normalization','pdf');
hold on;
plot(X1,N1,'r--');
title('标准正态分布的直方图');
figure
histogram(Y,20,'Normalization','pdf');
hold on;
plot(Y1,N2,'r--');
title('N（2，1.2^2）正态分布的直方图');
%% 例题g(x)=2x,0=<x<=1的模拟（必会）
function y = g(x) %题目给的函数
y = 2.*x;
end
function x = g_1(y) %函数的逆
x = y./2;
end

n = 20000;
X = rand(n,1);
Y = rand(n,1).*2;
size = 0;
accept = zeros(size,1);
for i = 1:n
    if Y(i) <= g(X(i))
        size = size +1;
        accept(size) = X(i);
    end
end

X1 = linspace(0,1,100);
Y1 = g(X1);
figure
histogram(accept,20,'Normalization','pdf');
hold on
plot(X1,Y1,'r--');
title('服从g(x) = 2x,0=< x <= 1的随机变量直方图')
grid on

%% Bootstrap
function [q_lo,q_hi] = Bootstrap(n)
X = rand(n,1);
B0 = 2000;
B_X = zeros(B0,1);
for i = 1:B0
    % 生成随机排列，取前n个索引
    idx = randi(n,1,n); %有放回抽样
    B = X(idx);
    B_X(i) = mean(B);
end
q_lo = prctile(B_X, 2.5);
q_hi = prctile(B_X, 97.5);
end
