clear; close all; clc;

N = 15;
d = 1/2;

f = zeros(N, 1);
f(1) = 1;
f_t = f.';

theta_nulls = zeros(N,1);
theta_nulls(1:5) = [0; 10 ; -10; 70; -70];
theta_nulls_rad = deg2rad(90-theta_nulls);

pos = (0:1:N-1).';
k = 2*pi*d*cos(theta_nulls_rad);
k_pos = pos * k.';
V = exp(-1j*k_pos);

w = f_t / V;
w_1 = 1;

theta = linspace(-90,90,500).';
theta_rad = deg2rad(90 - theta);

k_all = 2*pi*d*cos(theta_rad);
k_pos_all = pos * k_all.';
V_all = exp(-1j*k_pos_all);

y = abs(w * V_all);
y = y / max(y);

theta0 = 0;               % degrees
theta0_rad = deg2rad(90 - theta0);

psi  = 2*pi*d*cos(theta_rad);
psi0 = 2*pi*d*cos(theta0_rad);

Delta = psi - psi0;

top_term    = sin(N*Delta/2);
bottom_term = N * sin(Delta/2);

F = abs(top_term ./ bottom_term);

figure;
plot(theta,y,'r-','LineWidth',1.8);
grid on;
hold on;
plot(theta, F,'b--','LineWidth',1.8);
xlabel('pi/2 - theta'); ylabel('|F|');
title('Null steering, d = 1/2, N = 5');
legend('F0', 'F');

