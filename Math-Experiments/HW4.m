clc
close all
%% T2
%欧拉方法的编写
function y=Euler(x0,y0,x_final,h,f)
x =x0:h:x_final;
n =length(x);
y =zeros(n,1); %改成列向量了
y(1) = y0';
for i = 2:n
    y(i)=y(i-1)+h*f(x(i-1),y(i-1));
end
end

%4级4阶龙格库塔方法的编写
function y = runge_kutta_4system(x0,y0,f,h,x_final)
x = x0:h:x_final;
n = length(x);
y = zeros(n,1);
y(1) = y0;
for i=2:n
    k1 = f(x(i-1),y(i-1));
    k2 = f(x(i-1)+h/2,y(i-1)+h*k1/2);
    k3 = f(x(i-1)+h/2,y(i-1)+h*k2/2);
    k4 = f(x(i-1)+h,y(i-1)+h*k3);
    y(i) = y(i-1)+h*(k1+2*k2+2*k3+k4)/6;
end
end

%% T2(1)
function y1 = f(x,y) %导数
y1 = y+2*x;
end

function y_exact = exact_answer(x)
y_exact = 3*exp(x)-2*x-2;
end

x0 = 0;
x_final = 1;
y0 = 1;
h = 0.05;

%欧拉方法
y_Euler = Euler(x0,y0,x_final,h,@f);
%龙格库塔方法
y_RK4 = runge_kutta_4system(x0,y0,@f,h,x_final);

% 网格与精确解
x = x0:h:x_final;
y_ex = exact_answer(x);

%画图 数值解 vs 精确解
figure;
plot(x, y_ex,   'k-',  'LineWidth',1.5); 
hold on;
plot(x, y_Euler,'b--o','MarkerSize',4);
plot(x, y_RK4,  'r-.*','MarkerSize',6);
xlabel('x'); 
ylabel('y');
legend('精确解','RK4','Euler','Location','northwest');
title('精确解、Euler解与 RK4 数值解对比 (h=0.05)');
grid on;

% 输出末端误差与收敛阶估计
err_E = abs(y_Euler(end) - y_ex(end));
err_R = abs(y_RK4(end)   - y_ex(end));
fprintf('h = %.4f\n', h);
fprintf('Euler 末端误差 = %.3e\n', err_E);
fprintf('RK4   末端误差 = %.3e\n', err_R);

%% T2(2)
clc
close all

function y1 = f1(x,y)
y1 = x^2-y^2;
end

x0 = 0;
y0 = 1;
h = 0.05;
x_final = 1.5;

%欧拉方法
y_Euler = Euler(x0,y0,x_final,h,@f1);
%龙格库塔方法
y_RK4 = runge_kutta_4system(x0,y0,@f1,h,x_final);

%画图
x = x0:h:x_final;
figure
plot(x,y_RK4,'r-.*','MarkerSize',6);
hold on
plot(x,y_Euler,'b--o','MarkerSize',4);
xlabel('x'); 
ylabel('y');
legend('RK4','Euler','Location','northwest');
title('y(0)=1时Euler解与 RK4 数值解对比 ');
grid on;

%% T2（3）
clc
close all

%定义一阶方程组（向量化形式）
function dY = sys_ode(x, Y)
    y1 = Y(1);
    y2 = Y(2);
    n = 0.5;
    dy1 = y2;
    dy2 = -2*y2/x + (n^2/x^2 - 1)*y1;
    dY = [dy1; dy2];
end

%定义精确解函数（用于对比）
function y_ex = exact_Answer(x)
    y_ex = sin(x .* sqrt(2*pi ./ x)); 
end

% 欧拉方法
function Y = Euler_sys(x0, Y0, x_final, h, f)
    x = x0:h:x_final;
    n = length(x);
    Y = zeros(n, 2);
    Y(1, :) = Y0(:)';
    for i = 2:n
        Y(i, :) = Y(i-1, :) + h * f(x(i-1), Y(i-1, :)')';
    end
end

%龙格库塔4阶方法
function Y = RK4_sys(x0, Y0, x_final, h, f)
    x = x0:h:x_final;
    n = length(x);
    Y = zeros(n, 2);
    Y(1, :) = Y0(:)';
    for i = 2:n
        xi = x(i-1);
        Yi = Y(i-1, :)';
        k1 = f(xi, Yi);
        k2 = f(xi + h/2, Yi + h*k1/2);
        k3 = f(xi + h/2, Yi + h*k2/2);
        k4 = f(xi + h, Yi + h*k3);
        Y(i, :) = (Yi + h*(k1 + 2*k2 + 2*k3 + k4)/6)';
    end
end

%主程序
x0 = pi/2;
y1_0 = 2;
y2_0 = -2/pi;
x_final = 5*pi/2;
h = pi/10;

Y0 = [y1_0; y2_0]; % 初始状态向量

% 用两种方法求解
Y_Euler = Euler_sys(x0, Y0, x_final, h, @sys_ode);
Y_RK4   = RK4_sys(x0, Y0, x_final, h, @sys_ode);

% 计算精确解
x = x0:h:x_final;
y_exact_val = exact_Answer(x);

% 画图对比
figure;
hold on; grid on;
plot(x, Y_RK4(:,1), 'r-*', 'MarkerSize', 6, 'LineWidth', 1.5);
plot(x, Y_Euler(:,1), 'b--o', 'MarkerSize', 4);
plot(x, y_exact_val, 'k-', 'LineWidth', 2);
xlabel('x'); ylabel('y_1');
legend('RK4', 'Euler', 'Exact', 'Location', 'best');
title('求解 y_1 的对比 (y_1'' = y_2)');

figure;
hold on; grid on;
plot(x, Y_RK4(:,2), 'r-*', 'MarkerSize', 6, 'LineWidth', 1.5);
plot(x, Y_Euler(:,2), 'b--o', 'MarkerSize', 4);
xlabel('x'); ylabel('y_2');
legend('RK4', 'Euler', 'Location', 'best');
title('求解 y_2 的对比 (y_2'' = f(x,y_1,y_2))');

%% T9
clc;
clear; 
close all;

% 定义方程组（必须放在一个函数里，返回列向量）
function dY = competition_model(~, Y)
    x = Y(1);
    y = Y(2);
    
    % 根据原公式编写
    dx = x * (1 - x/100 - y/200);
    dy = y * (1 - x/50 - y/100);
    
    dY = [dx; dy];
end

% 设置参数并求解
ts = 0:0.1:100;
Y0 = [10; 10]; % 初始条件 [x0; y0]

% 一次性求解整个系统
[~, Y] = ode45(@competition_model, ts, Y0);

% 提取结果
X_vals = Y(:, 1);
Y_vals = Y(:, 2);

% 3. 画图
figure;
hold on; grid on; % hold on 必须加！
plot(ts, X_vals, 'r-*', 'MarkerSize', 4, 'LineWidth', 1.2);
plot(ts, Y_vals, 'b--o', 'MarkerSize', 4);
xlabel('时间 t');
ylabel('种群数量');
legend('种群 x', '种群 y', 'Location', 'best');
title('两种群竞争模型演化曲线');
figure
plot(X_vals, Y_vals, 'k-', 'LineWidth', 1.5); 
xlabel('x');
ylabel('y');
title('相图')

%% T9(2)
clc;
clear; 
close all;

% 定义方程组（必须放在一个函数里，返回列向量）
function dY = competition_model1(~,Y, r1,r2,n1,n2)
x = Y(1);
y = Y(2);

% 根据原公式编写
s1 = 1.5;
s2 = 1.7;
dx = r1*x * (1 - x/n1 - s1*y/n2);
dy = r2*y * (1 - s2*x/n1 - y/n2);

dY = [dx; dy];
end

% 设置参数并求解
ts = 0:0.1:100;
Y0 = [10; 10]; % 初始条件 [x0; y0]
r1 = 1;
r2 = 1;
n1 = 100;
n2 = 100;
% 一次性求解整个系统
[~, Y] = ode45(@competition_model1, ts,Y0, [],r1,r2,n1,n2);%额外参数要放在Y0后面

% 提取结果
X_vals = Y(:, 1);
Y_vals = Y(:, 2);

% 画图
figure;
hold on; grid on; % hold on 必须加！
plot(ts, X_vals, 'r-*', 'MarkerSize', 4, 'LineWidth', 1.2);
plot(ts, Y_vals, 'b--o', 'MarkerSize', 4);
xlabel('时间 t');
ylabel('种群数量');
legend('种群 x', '种群 y', 'Location', 'best');
title('s1=1.5,s2=1.7两种群竞争模型演化曲线');
