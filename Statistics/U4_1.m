%% 例4.15的画图
close all;
clear all;
clc;

% 输入数据
categories = {'浅色', '红色', '中等色', '深色', '黑色'};
counts = [5789, 1319, 9418, 5678, 157];
probabilities = [0.259, 0.059, 0.421, 0.254, 0.007];

%画图
figure
%概率分布图
subplot(1, 2, 1); % 分割窗口，左侧
b1 = bar(probabilities, 'FaceColor', [0.2 0.4 0.8]); % 绘制概率条形图
title('苏格兰儿童不同发色的概率分布');
set(gca, 'XTickLabel', categories); % 设置X轴标签
ylabel('概率');
grid on;
% 在柱状图上方添加数值标签
xt = 1:numel(probabilities);
yt = probabilities;
labels = string(probabilities);
text(xt, yt, labels, 'HorizontalAlignment', 'center', ...
    'VerticalAlignment', 'bottom', 'FontSize', 10);

%频率分布图
subplot(1, 2, 2); % 分割窗口，右侧
b2 = bar(counts, 'FaceColor', [0.8 0.4 0.2]); % 绘制频率条形图
set(gca, 'XTickLabel', categories); % 设置X轴标签
ylabel('频率');
title('苏格兰儿童不同发色的频率分布');
grid on;
% 在柱状图上方添加数值标签
yt2 = counts;
labels2 = string(counts);
text(xt, yt2, labels2, 'HorizontalAlignment', 'center', ...
    'VerticalAlignment', 'bottom', 'FontSize', 10);

%% 例4.17
close all;
clear all;
clc;

%输入数据
X = [33.4,38.6,41.7,43.9,44.4,45.3,46.1,47.6,50.0,52.4,52.7,53.9,54.3,55.1,56.4,56.5,60.7,61.8,62.2,63.4,65.5,66.6,70.0,71.5];
%均值为 53.91，样本标准差为 10.07的正态分布
x = linspace(30, 75, 1000); % 生成1000个均匀分布在30到75之间的点
Y = zhengtai((x-53.91)./10.07);
%近似直方图的实线
%连接点，画出密度折线，近似密度

%画出直方图
figure;
histogram(X, 10, 'Normalization', 'pdf');
hold on;
plot(x,Y, 'r--', 'LineWidth', 2);
hold on;
%连接点，画出密度折线，近似密度
[counts, edges] = histcounts(X, 10, 'Normalization', 'pdf');
centers = (edges(1:end-1) + edges(2:end))/2;
plot(centers, counts, 'b-o', 'LineWidth', 1);
grid on;
title('二氧化硫的分布');
xlabel('二氧化硫');
ylabel('概率');
legend('样本数据直方图', '正态分布','近似密度曲线');

%标准正态分布的密度函数
function y = zhengtai(x)
y = exp(-x.^2./2)/sqrt(2*pi);
end