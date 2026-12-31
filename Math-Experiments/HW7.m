%% T2(4)
close all;
clear all;
clc;
function z = exam070204(x,a1,a2,c) %数值梯度
z = -1/((x-a1)'*(x-a1)+c(1))-1/((x-a2)'*(x-a2)+c(2));
end

function [f,g] = exam070204_1(x,a1,a2,c) %分析梯度
f = -1/((x-a1)'*(x-a1)+c(1))-1/((x-a2)'*(x-a2)+c(2));
if nargout > 1
    g(1) = 2*(x(1)-a1(1))/((x(1)-a1(1))^2+(x(2)-a1(2))^2+c(1))^2+2*(x(1)-a2(1))/((x(1)-a2(1))^2+(x(2)-a2(2))^2+c(2))^2;
    g(2) = 2*(x(2)-a1(2))/((x(1)-a1(1))^2+(x(2)-a1(2))^2+c(1))^2+2*(x(2)-a2(2))/((x(1)-a2(1))^2+(x(2)-a2(2))^2+c(2))^2;
end
end

x0 = [9;9]; %手动修改初值即可
a1 = [4;4];
a2 = [2.5;3.8];
c = [0.7,0.73];

% BFGS方向
opt1 = optimset('LargeScale', 'off', 'MaxFunEvals', 1000); %数值梯度
[x1, v1, exit1, out1] = fminunc(@exam070204, x0, opt1,a1,a2,c);

opt11 = optimset('LargeScale', 'off', 'MaxFunEvals', 1000,'GradObj','on'); %分析梯度
[x11, v11, exit11, out11] = fminunc(@exam070204_1, x0, opt11,a1,a2,c);

% DFP方向
fopt2 = optimset(opt1, 'HessUpdate', 'dfp'); % 数值梯度
[x2, v2, exit2, out2] = fminunc(@exam070204, x0, fopt2,a1,a2,c);

fopt22 = optimset(opt1, 'HessUpdate', 'dfp','GradObj','on'); % 分析梯度
[x22, v22, exit22, out22] = fminunc(@exam070204_1, x0, fopt22,a1,a2,c);

% 最快下降法
fopt3 = optimset(opt1, 'HessUpdate', 'steepdesc'); % 数值梯度
[x3, v3, exit3, out3] = fminunc(@exam070204, x0, fopt3,a1,a2,c);

fopt33 = optimset(opt1, 'HessUpdate', 'steepdesc','GradObj','on'); % 分析梯度
[x33, v33, exit33, out33] = fminunc(@exam070204_1, x0, fopt33,a1,a2,c);

% 输出结果
disp('初值: x0 = [9:9]');
disp('数值方法计算梯度时：');
fprintf('BFGS方向得出的最优解 [%.4f, %.4f], 对应函数值 %.6f, 迭代次数 %d\n',x1,v1,out1.funcCount);
fprintf('DFP方向得出的最优解 [%.4f, %.4f], 对应函数值 %.6f, 迭代次数 %d\n',x2,v2,out2.funcCount);
fprintf('最快下降方向得出的最优解 [%.4f, %.4f], 对应函数值 %.6f, 迭代次数 %d\n',x3,v3,out3.funcCount);
disp('分析方法计算梯度时：');
fprintf('BFGS方向得出的最优解 [%.4f, %.4f], 对应函数值 %.6f, 迭代次数 %d\n',x11,v11,out11.funcCount);
fprintf('DFP方向得出的最优解 [%.4f, %.4f], 对应函数值 %.6f, 迭代次数 %d\n',x22,v22,out22.funcCount);
fprintf('最快下降方向得出的最优解 [%.4f, %.4f], 对应函数值 %.6f, 迭代次数 %d\n',x33,v33,out33.funcCount);

%% T6
close all;
clear all;
clc;

function f = exam0706(x,t)
f = x(1)+x(2)*exp(-x(4)*t)+x(3)*exp(-x(5)*t);
end

x0 = [0.5,1.5,-1,0.01,0.02];
% 数据
t = (1:33) * 10 - 10; % 计算 t
t = t(:);
y_original = [0.844, 0.908, 0.932, 0.936, 0.925, 0.908, 0.881, 0.850, 0.818, ...
    0.784, 0.751, 0.718, 0.685, 0.658, 0.628, 0.603, 0.580, 0.558, ...
    0.538, 0.522, 0.506, 0.490, 0.478, 0.467, 0.457, 0.448, 0.438, ...
    0.431, 0.424, 0.420, 0.414, 0.411, 0.406];
y_original = y_original(:);
%扰动数据
e = rand(33,1)*0.1-0.05;
y = y_original + e;

%拟合
options = optimoptions('lsqcurvefit', 'Display', 'iter');
[x1,norm1,res1,output1] = lsqcurvefit(@exam0706,x0,t,y_original, [], [], options);
fprintf('原始数据的拟合结果 %s\n', mat2str(x1, 6));

[x2,norm2,res2] = lsqcurvefit(@exam0706,x0,t,y, [], [], options);
fprintf('扰动数据的拟合结果 %s\n', mat2str(x2, 6));