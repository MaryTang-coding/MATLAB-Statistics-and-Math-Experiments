close all;
clear all;
clc;
%% 雅可比迭代法的编写
function [X,inter] = Yakebi(A,x0,b,tol,max_inter)
D = diag(diag(A)); %对角矩阵
L = tril(A,-1); %下三角矩阵
U = triu(A,1); %上三角矩阵
B = -D\(L+U);
f = D\b;
inter = 0;
X = x0;
while inter<max_inter
    inter = inter+1;
    X_new = B*X+f;
    if norm(X_new - X, inf) < tol || norm(X_new - X, inf)/norm(X, inf) < tol
        X = X_new;
        break;
    end
    X = X_new;
end
if inter == max_inter
    disp('达到最大迭代次数，未收敛');
else
    disp(['迭代次数: ', num2str(inter)]);
end
end

%% 高斯-赛德尔迭代编写
function [X,inter] = Gasse(A,x0,b,max_inter,tol)
D = diag(diag(A)); %对角矩阵
L = tril(A,-1); %下三角矩阵
U = triu(A,1); %上三角矩阵
B = (D-L)\U;
f = (D-L)\b;
inter = 0;
X = x0;
while inter <max_inter
    X_new = B*X+f;
    if norm(X_new - X, inf) < tol || norm(X_new - X, inf)/norm(X, inf) < tol
        X=X_new;
        break;
    end
    X = X_new;
    inter = inter+1;
end
if inter == max_inter
    disp('达到最大迭代次数，未收敛');
else 
    disp(['迭代次数: ', num2str(inter)]);
end
end

%% T2
close all;
clear all;
clc;

A = [5,-1,-3;-1,2,4;-3,4,15];
b = [-1;0;4];
x0 = [1;1;1];
tol = 1e-3;
%用雅可比迭代法求解
max_inter = 200;
[X1,inter1] = Yakebi(A,x0,b,tol,max_inter);
disp('雅可比解向量:');
disp(X1);
%用高斯-赛德尔迭代法求解
max_inter = 100;
[X2,inter2] = Gasse(A,x0,b,max_inter,tol); 
disp('高斯-赛德尔解向量:');
disp(X2);

%分析收敛性：高斯-赛德尔迭代法的收敛速度比雅可比迭代法快
%% T3(1)
close all;
clear all;
clc;

n = 20;
A1 = sparse(1:n,1:n,3,n,n);%对角元素
A2 = sparse(1:n-1,2:n,-1/2,n,n);
A3 = sparse(1:n-2,3:n,-1/4,n,n);
A4 = sparse(2:n,1:n-1,-1/2,n,n);
A5 = sparse(3:n,1:n-2,-1/4,n,n);
A = A1+A2+A3+A4+A5;

x0 = [ 1234.567890123;%初始值
     -8765.432109876;
      3456.789012345;
     -2345.678901234;
      9876.543210987;
     -4567.890123456;
      6543.210987654;
     -7890.123456789;
      2345.678901234;
     -5678.901234567;
      8765.432109876;
     -3456.789012345;
      5432.109876543;
     -9876.543210987;
      1234.567890123;
     -6543.210987654;
      7890.123456789;
     -2345.678901234;
      4567.890123456;
     -8765.432109876];

b = [-5432.109876543;%右端向量
      9876.543210987;
     -1234.567890123;
      6543.210987654;
     -7890.123456789;
      2345.678901234;
     -4567.890123456;
      8765.432109876;
     -3456.789012345;
      5432.109876543;
     -9876.543210987;
      1234.567890123;
     -6543.210987654;
      7890.123456789;
     -2345.678901234;
      4567.890123456;
     -8765.432109876;
      3456.789012345;
     -5432.109876543;
      9876.543210987];
max_inter = 100;
tol = 1e-3;
fprintf('初值为: %s  右端项向量为: %s\n', mat2str(x0), mat2str(b));
%用雅可比迭代法求解
[X1,inter1] = Yakebi(A,x0,b,tol,max_inter);
disp('雅可比解向量:');
disp(X1);
%用高斯-赛德尔迭代法求解
[X2,inter2] = Gasse(A,x0,b,max_inter,tol); 
disp('高斯-赛德尔解向量:');
disp(X2);

%% T3(2)
close all;
clear all;
clc;

n = 20;
k = 9;%对角元素增长倍数
A1 = sparse(1:n,1:n,3*k,n,n);%对角元素
A2 = sparse(1:n-1,2:n,-1/2,n,n);
A3 = sparse(1:n-2,3:n,-1/4,n,n);
A4 = sparse(2:n,1:n-1,-1/2,n,n);
A5 = sparse(3:n,1:n-2,-1/4,n,n);
A = A1+A2+A3+A4+A5;

x0 = ones(n,1);
b = zeros(n,1);
max_inter = 100;
tol = 1e-5;

%用雅可比迭代法求解
fprintf('对角元素为 %d， 增长倍数为 %d\n', 3*k,k);
[X1,inter1] = Yakebi(A,x0,b,tol,max_inter);
disp('雅可比解向量:');
disp(X1);