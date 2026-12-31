%% 均匀分布 U[0,1] 的随机样本与直方图
n = 10000;                  % 样本数量
data = rand(1, n);          % 生成 n 个 U[0,1] 随机数

figure;
histogram(data, 20, 'Normalization', 'pdf');   % 20 个箱子，纵轴为概率密度
hold on;

% 叠加理论 PDF 曲线作对比（U[0,1] 的密度在 [0,1] 上恒为 1）
x = 0:0.01:1;
plot(x, ones(size(x)), 'r-', 'LineWidth', 2);

xlabel('x'); ylabel('概率密度');
title('均匀分布 U[0,1] 的直方图');
legend('样本直方图', '理论 PDF');
grid on;
%% 指数分布的数据与直方图

%% 二项分布的的数据与直方图

%% 正态分布的数据与直方图
clear

%生成10000个标准正态分布随机数
n = 10000;
X = randn(n,1);%生成n个标准正态分布随机数，均值 0，方差 1
x = linspace(-4, 4, 1000); % 生成1000个均匀分布在-4到4之间的点
Y = zhengtai(x);

%画直方图
figure;
histogram(X,50,'Normalization', 'pdf')%50 表示分成 50 个区间;'Normalization','pdf' 让直方图纵轴表示概率密度
hold on
plot(x, Y, 'r-', 'LineWidth', 2);
xlabel('x');
ylabel('概率');
title('标准正态分布直方图模拟');
grid on

function y = zhengtai(x)
y = exp(-x.^2./2)/sqrt(2*pi);
end
%% 例题g(x)=2x,0=<x<=1的模拟（必会）
clear
%法一（逆变换法）
%参数设置
n = 10000;

%均匀分布变量
U = rand(n,1); %rand本身生成的都是服从0到1均匀分布的点，括号里面的内容是要生成多少个以及是什么形式的

%逆变换法
X = sqrt(U);

%画图
figure
histogram(X,50,'Normalization', 'pdf');
hold on

title('函数分布直方图模拟')
xlabel('x')
ylabel('概率密度')
grid on

%% 伽马分布的模拟