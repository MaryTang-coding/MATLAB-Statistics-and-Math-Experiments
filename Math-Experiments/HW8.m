close all;
clear all;
clc;

A = [2,1,2;3,3,1];
b = [4;3];
v = [0;0;0];
c = [4;1;1];
%x0 = [1/2;0;3/2];
options = optimoptions('linprog','Algorithm','interior-point','Display','off');
[x,fv,ef,out,lambda] = linprog(c,[],[],A,b,v,[],options);
fprintf('最优解是:\n');
disp(x);
fprintf('最优目标函数值: %g\n', fv);