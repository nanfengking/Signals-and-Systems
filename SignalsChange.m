t = -5:0.01:10;
u = @(t) t >= 0; % 定义阶跃函数
x = @(t) exp(-0.5*t) .* u(t);

figure;
subplot(2,2,1); plot(t, x(t)); title('原始信号 x(t)'); grid on;
subplot(2,2,2); plot(t, x(t-3)); title('时移 x(t-3)'); grid on;
subplot(2,2,3); plot(t, x(2*t)); title('尺度变换 x(2t)'); grid on;
subplot(2,2,4); plot(t, x(-0.5*t + 2)); title('复合变换 x(-0.5t+2)'); grid on;