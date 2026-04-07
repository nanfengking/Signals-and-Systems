dt = 0.01;
t_x = -100:dt:2;
x = ones(size(t_x)); % 矩形脉冲 x(t)

t_h = -99:dt:1;
h = ones(size(t_h)); % 矩形脉冲 h(t)

% 执行卷积
y = conv(x, h) * dt; 

% 修正时间轴：卷积结果的起始时间 = t_x(1) + t_h(1)
t_y = (0:length(y)-1)*dt + (t_x(1) + t_h(1));

figure;
plot(t_y, y, 'LineWidth', 2);
title('x(t) * h(t) 的卷积结果（梯形）');
xlabel('时间 t'); ylabel('幅度'); grid on;