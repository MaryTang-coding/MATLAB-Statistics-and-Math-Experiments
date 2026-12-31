close all;
clear all;
clc;

function z = f(x) %目标函数
z = 100*(x(2)-x(1)^2)^2+(1-x(1))^2+90*(x(4)-x(3)^2)^2+(1-x(3))^2+10.1*((1-x(2))^2+(1-x(4))^2)+19.8*(x(2)-1)*(x(4)-1);
end
%约束条件
function [c,ceq] = C(x)
c(1) = x(1)*x(2)-x(1)-x(2)+1.5;
c(2) = -x(1)*x(2)-10;
c(3) = x(1)*x(2)*x(3)*x(4)-100;
c(4) = -x(1)*x(2)*x(3)*x(4)-100;
ceq = [];%没有非线性等式约束
end
v1 = [-10, -10, -10, -10];
v2 = [ 10,  10,  10,  10];
x0 = [8,5,3,1]; %可修改初值
options = optimoptions('fmincon','Algorithm','interior-point','Display','off');
[x,fv,ef,out,lag,grad,hess] = fmincon(@f,x0,[],[],[],[],v1,v2,@C,options);
fprintf('初值是 x0 = [%.4f, %.4f, %.4f, %.4f]\n', x0);
fprintf('最优解是:\n');
disp(x);
fprintf('最优目标函数值: %g\n', fv);
