% 系统方程: y' + 2y = x -> 传递函数为 1/(s + 2)
num = 1;      % 分子系数
den = [1, 2];   % 分母系数 (s + 2)
sys = tf(num, den);

t = 0:0.01:5;

% 1. 冲激响应
[h, th] = impulse(sys, t);

% 2. 阶跃响应
[s, ts] = step(sys, t);

% 3. 数值验证：对冲激响应积分得到阶跃响应
s_sim = cumsum(h) * 0.01; 

figure;
subplot(2,1,1); plot(th, h); title('冲激响应 h(t)'); grid on;
subplot(2,1,2); 
plot(ts, s, 'b', 'LineWidth', 2); hold on;
plot(th, s_sim, 'r--', 'LineWidth', 2); 
legend('理论阶跃响应', '冲激响应积分值');
title('验证：s(t) = \int h(\tau)d\tau'); grid on;