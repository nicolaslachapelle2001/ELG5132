clear; close all; clc;

N = 5;
d = 1/2;

f = zeros(N, 1);
f(1) = 1;

f_t = transpose(f);

theta_nulls = [0,40,-40,70,-70];
theta_nulls_rad = deg2rad(90-theta_nulls);

theta = linspace(-90,90,500);   % degrees (column)
theta_rad = deg2rad(90 - theta);

pos = (0:1:N-1).';
k = 2*pi*d*cos(theta_nulls_rad);
k_pos = k*pos;

V = exp(-1*j*k_pos);

f_t = zeros(N, 1);
f_t(1) = 1;

w = (V') \ conj(f_t);

k_all = 2*pi*d*cos(theta_rad);
k_pos_all = k*pos;
V_all = exp(-1*j*k_pos_all);
y = abs(w'*V_all);


plot(theta,y,'b-','LineWidth',1.8); grid on;
xlabel('Complementary angle, deg'); ylabel('Normalized |AF|');
title('Null Steering via Pattern Sampling (N=5, d=\lambda/2)');
xline([40 -40 70 -70],'m--');
legend('|F(\theta)|','Location','best');


theta = linspace(-90,90,500);   % degrees (column)
theta_rad = deg2rad(90 - theta);
