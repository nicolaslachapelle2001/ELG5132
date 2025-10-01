clear; close all; clc;

N = 10;
d = 1/2; % in wavelengths

theta = linspace(-20,90,500).';   % degrees (column)
theta_rad = deg2rad(90 - theta);

theta0 = [0,30,60];               % degrees
theta0_rad = deg2rad(90 - theta0);

psi  = 2*pi*d*cos(theta_rad);
psi0 = 2*pi*d*cos(theta0_rad);

Delta = psi - psi0;

top_term    = sin(N*Delta/2);
bottom_term = N * sin(Delta/2);

F = abs(top_term ./ bottom_term);

figure;
plot(theta, F, 'LineWidth', 1.5);
xlabel('\theta_{norm} (degrees)');
ylabel('|AF(\theta)|');
title(sprintf('ULA Array Factor', N, d, theta0));
grid on;
xlim([-20 90]);
legend('\theta_0 = 0°','\theta_0 = 30°','\theta_0 = 60°','Location','northeast');
