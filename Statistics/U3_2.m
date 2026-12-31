%% 伽马分布
clear; clc; close all;

% 公共参数
beta = 2.0;
N = 20000;

% 0 < alpha < 1
alphaA = 0.7; %可调整
XA = sample_gamma_alpha_lt_1(alphaA, beta, N);

% alpha >= 1
alphaB = 3.0;
XB = sample_gamma_alpha_ge_1(alphaB, beta, N);

% 画两个子图 
figure('Color','w','Position',[100 100 1100 450]);

subplot(1,2,1);
plot_hist_with_density(XA, alphaA, beta, ...
    sprintf('情况 A: 0 < \\alpha < 1  (\\alpha=%.2f, \\beta=%.2f)', alphaA, beta));

subplot(1,2,2);
plot_hist_with_density(XB, alphaB, beta, ...
    sprintf('情况 B: \\alpha \\geq 1  (\\alpha=%.2f, \\beta=%.2f)', alphaB, beta));


%% ============================================================
%  辅助函数：画频率直方图 + 理论 Gamma 密度红线

function plot_hist_with_density(X, alpha, beta, ttl)
    histogram(X, 60, 'Normalization', 'pdf', ...
        'FaceColor', [0.3 0.6 0.9], 'EdgeColor', 'none');
    hold on;

    xGrid = linspace(0, max(X), 1000);
    yGrid = gamma_pdf(xGrid, alpha, beta);   % 自己写的密度函数
    plot(xGrid, yGrid, 'r-', 'LineWidth', 2);

    xlabel('x');
    ylabel('概率密度');
    title(ttl);
    legend('模拟频率直方图', '理论 Gamma 密度', 'Location', 'best');
    grid on;
    hold off;
end


%% ============================================================
%  自定义 Gamma 密度函数
function y = gamma_pdf(x, alpha, beta)
    y = zeros(size(x));
    idx = x > 0;
    y(idx) = x(idx).^(alpha-1) .* exp(-x(idx)/beta) ...
             ./ (beta^alpha * gamma(alpha));
end


%% ============================================================
%  情况 A：0 < alpha < 1
function X = sample_gamma_alpha_lt_1(alpha, beta, N)
    C = 1/alpha + exp(-1);

    X = zeros(N, 1);
    nAccepted = 0;
    nTotal = 0;

    while nAccepted < N
        nTotal = nTotal + 1;

        U1 = rand;
        if U1 <= 1/(alpha*C)
            Y = (alpha * C * U1)^(1/alpha);
        else
            Y = -log(C * (1 - U1));
        end

        U2 = rand;
        if Y <= 1
            ratio = exp(-Y);
        else
            ratio = Y^(alpha - 1);
        end

        if U2 <= ratio
            nAccepted = nAccepted + 1;
            X(nAccepted) = beta * Y;
        end
    end

    fprintf('情况 A: alpha=%.2f, 接受率 = %.4f\n', alpha, N / nTotal);
end


%% ============================================================
%  情况 B：alpha >= 1，指数提议分布法
function X = sample_gamma_alpha_ge_1(alpha, beta, N)
    lambda = (alpha - 1) / beta;
    if lambda <= 0
        lambda = 1 / beta;
    end

    % alpha = 1 时，Gamma(1,beta) = Exp(1/beta)
    % 用逆变换采样：Y = -beta * log(rand)
    if abs(alpha - 1) < 1e-12
        X = -beta * log(rand(N,1));
        fprintf('情况 B: alpha=1，直接使用指数分布采样。\n');
        return;
    end

    xStar = (alpha - 1) / (1/beta - lambda);

    f = @(x) gamma_pdf(x, alpha, beta);
    g = @(x) lambda * exp(-lambda * x);

    M = f(xStar) / g(xStar);

    X = zeros(N, 1);
    nAccepted = 0;
    nTotal = 0;

    while nAccepted < N
        nTotal = nTotal + 1;

        % 用逆变换采样代替 exprnd：Y ~ Exp(lambda)
        Y = -log(rand) / lambda;

        U = rand;

        ratio = f(Y) / (M * g(Y));
        if U <= ratio
            nAccepted = nAccepted + 1;
            X(nAccepted) = Y;
        end
    end

    fprintf('情况 B: alpha=%.2f, 接受率 = %.4f\n', alpha, N / nTotal);
end