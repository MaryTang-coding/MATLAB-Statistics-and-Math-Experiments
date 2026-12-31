%% 用fzero和fsovle求方程的根
close all;
clear all;
clc;
F = @(x)sin(x)-x^2/2;
x0 = [1/2,pi/10,pi/3,pi/2];%设置不同初值
n = length(x0);
for i = 1:n
    options = optimset('Display', 'off', 'TolX', 1e-10);
    [xi_fzero,fval,exitflag, output] = fzero(F,x0(i),options);
    [xi_fsolve,fval1,exitflag,output1] = fsolve(F,x0(i),options);
    fprintf('（fzero求根）初值：x0 = %.6f,根的近似值为x = %.6f,迭代次数n = %d\n',x0(i),xi_fzero,output.iterations);
    fprintf('（fsolve求根）初值：x0 = %.6f,根的近似值为x = %.6f,迭代次数n = %d\n',x0(i),xi_fsolve,output.iterations);
    fprintf('\n');
end
%% 不同根的收敛域是指初始值给在哪个范围里，程序才不会跑飞，才能找到那个根
close all;
clear all;
clc;
x1 = 1.404415;
f = @(x) cos(x)-x;
F = @(x)sin(x)-x^2/2;
disp(f(x1));
disp(F(x1));
%% 迭代法编写

function x = MyDiedai(G,x0,max_inter,tol)
inter = 0;
x = x0;
while inter<max_inter
    inter = inter+1;
    x_new = G(x);
    if norm(x_new-x,inf)<tol ||norm(x_new-x,inf)/norm(x,inf)<tol
        x = x_new;
        break;
    end
    x = x_new; %更新
end
if inter== max_inter
    disp('MyDiedai达到最大迭代次数，未收敛');
else 
    disp(['MyDiedai的迭代次数: ', num2str(inter)]);
end
end
%% 牛顿法编写
function x = NewTun(F,f,x0,max_inter,tol)
inter = 0;
x = x0;
while inter<max_inter
    inter = inter+1;
    x_new = x-F(x)/f(x);
    if norm(x_new-x,inf)<tol || norm(x_new-x,inf)/norm(x,inf)<tol
        x = x_new;
        break;
    end
    x = x_new;
end
if inter == max_inter
    disp('NewTun法达到最大迭代次数，未收敛');
else
    disp(['Newtun法迭代次数：',num2str(inter)]);
end
end

%% 主程序
close all;
clear all;
clc;

x0 = pi/2;%初值
max_inter = 100;%最大迭代次数
tol = 1e-10;%误差

%使用自己编写的迭代函数求解
G = @(x) sqrt(2*sin(x)); %迭代函数
X1 = MyDiedai(G,x0,max_inter,tol);
fprintf('初值x0 = %.6f,根的近似值为x = %.6f\n',x0,X1);

%使用牛顿法求解
F = @(x) sin(x)-x^2/2;
f = @(x) cos(x)-x;
X2 = NewTun(F,f,x0,max_inter,tol);
fprintf('初值x0 = %.6f,根的近似值为x = %.6f\n',x0,X2);