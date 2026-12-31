%% T6
format long
x = 4/3-1;
y = 3*x;
z = 1-y;

%% T7
x = 0.988:.0001:1.012;
y = x.^7-7*x.^6+21*x.^5-35*x.^4+35*x.^3-21*x.^2+7*x-1;
plot(x,y)

%% T8
function y = myfunc(a,n)
volume = a;
for i = 1: n
    volume = sqrt(volume); 
end
for i = 1:n
    volume = volume^2;
end
y = volume;
end

a = 4;
for i = 1:100
    result = myfunc(a,i);
    disp(result);
end

%% T10
r = [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20];
p = poly(r);
r1 = roots(p);
t = p(3);
m = 1/10^5;
p(3) = t+m;
r2 = roots(p); %当那个实数取10的负五次方时
m = 1/10^7;
p(3) = t+m;
r3 = roots(p); %当那个实数取10的负七次方时