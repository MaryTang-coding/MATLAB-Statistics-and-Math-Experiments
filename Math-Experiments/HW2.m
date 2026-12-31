%% Lagrange插值
function y = lagr(x0, y0, x)
n = length(x0);  % 节点数
m = length(x);   % 插值点数
y = zeros(1, m); % 初始化输出数组

for i = 1:m
    z = x(i); % 当前插值点
    s = 0;    % 初始化插值和

    for k = 1:n
        p = 1; % 初始化插值基函数

        for j = 1:n
            if j ~= k
                p = p * (z - x0(j)) / (x0(k) - x0(j));
            end
        end

        s = s + p * y0(k); % 更新插值和
    end

    y(i) = s; % 赋值插值结果
end
end

%% T2
%使用P1，P2，P3节点
%生成节点(x0,y0)
x0 = [0,4,16]; 
y0 = sqrt(x0);

%生成插值点
x = 5;
%计算精确值
y = sqrt(x);

%计算拉格朗日插值
y1 = lagr(x0,y0,x);
%计算分段线性插值
y2 = interp1(x0,y0,x);
%计算三次样条插值
y3 = spline(x0,y0,x);

%% 使用P3，P4,P5节点
%生成节点(xx0,yy0)
xx0 = [4,9,16]; 
yy0 = sqrt(xx0);

%生成插值点
xx = 5;
%计算精确值
yy = sqrt(xx);

%计算拉格朗日插值
yy1 = lagr(xx0,yy0,xx);
%计算分段线性插值
yy2 = interp1(xx0,yy0,xx);
%计算三次样条插值
yy3 = spline(xx0,yy0,xx);

%% 使用P2，P3，P4节点
%生成节点(xxx0,yyy0)
xxx0 = [1,4,9]; 
yyy0 = sqrt(xxx0);

%生成插值点
xxx = 5;
%计算精确值
yyy = sqrt(xxx);

%计算拉格朗日插值
yyy1 = lagr(xxx0,yyy0,xxx);
%计算分段线性插值
yyy2 = interp1(xxx0,yyy0,xxx);
%计算三次样条插值
yyy3 = spline(xxx0,yyy0,xxx);

%由左到右分别是使用节点P1，P3，P5；P3，P4,P5；P2，P3，P4
disp([y,y1,y2,y3;yy,yy1,yy2,yy3;yyy,yyy1,yyy2,yyy3]);
disp([y,y1-y,y2-y,y3-y;yy,yy1-yy,yy2-yy,yy3-yy;yyy,yyy1-yyy,yyy2-yyy,yyy3-yyy]);%误差
%节点越少，误差越大 
%节点数相同的情况下，取离插值越远的点误差越大