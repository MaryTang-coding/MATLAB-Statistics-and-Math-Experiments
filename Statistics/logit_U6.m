%%（1）模拟 X1...Xn (使用逆变换法)
close all;
clear all;
clc;

n = 500;
U = rand(n,1);
theta = 2.5;
g1 =@(n,theta) theta + log(U./(1-U));
X = g1(n,theta);
%% (2)
%计算得对数似然函数一阶导数等于0的结果是
%sum exp(-(x-theta))-1./1+exp(-(x-theta)) = 0

%% (3)
theta0 = mean(X);
g = @(theta) sum(tanh((X - theta) / 2)); %对数似然函数的一阶导数
h = @(theta) -0.5 * sum(sech((X - theta) / 2).^2);  %对数似然函数的二阶导数

max_inter = 100;
tol = 1e-6;
theta1 = theta0;
for inter = 1:max_inter
    g_val = g(theta1);
    h_val = h(theta1);
    if abs(g_val) < tol
        break;
    end
    theta1 = theta1-g_val/h_val;
end
fprintf('牛顿法估计的 theta_hat = %.4f (真实值 %.4f)\n', theta1, theta);

%% (4)
close all;
clear all;
clc;

function theta_val = MLEtheta(n,theta)
U = rand(n,1);
g1 =@(n,theta) theta + log(U./(1-U));
X = g1(n,theta);

g = @(theta) sum(tanh((X - theta) / 2)); %对数似然函数的一阶导数
h = @(theta) -0.5 * sum(sech((X - theta) / 2).^2);  %对数似然函数的二阶导数

max_inter = 100;
tol = 1e-6;
theta_val = mean(X);
for inter = 1:max_inter
    g_val = g(theta_val);
    h_val = h(theta_val);
    if abs(g_val) < tol
        break;
    end
    theta_val = theta_val-g_val/h_val;
end
end

theta = 2.5;
N = 10:1000;
theta_vals = zeros(size(N));
tol1 = zeros(size(N)); %计算MLE与真实值的相对误差
for i = 1:length(N)
    theta_vals(i) = MLEtheta(N(i), theta);
    tol1(i) = abs(theta_vals(i)-theta)/theta;
end

figure
plot(N, theta_vals);
yline(2.5, 'r-');
title('随着模拟次数N增大，求出参数MLE的变化')
xlabel('N');
ylabel('theta的MLE');
figure
plot(N,tol1);
yline(0,'r-');
title('随着模拟次数N增大，参数MLE与真实值之间相对误差的变化')
xlabel('N');
ylabel('theta的MLE与真实值2.5之间的相对绝对误差');
%% (5)
close all;
clear all;
clc;

N = 100;
theta = 2.5;
repeat = 10000;
theta1 = zeros(repeat,1);
for i = 1:repeat
    theta1(i) = MLEtheta(N,theta);
end

Var = var(theta1);%求方差
g = @(X,theta) tanh((X - theta) / 2); %对数似然函数的一阶导数
U = rand(N,1);%模拟
X =theta + log(U./(1-U));
I = mean(g(X,theta).^2);
m = sqrt(1/I);
x = linspace(-6,6,1000);
y = exp(-(x.^2)/(2*m^2)) / (m*sqrt(2*pi));
Theta = 10*(theta1-theta);

figure
histogram(Theta,50,'Normalization','pdf');
hold on;
plot(x,y,'r-');
hold off;
xlabel('theta估计量');
ylabel('位势');