function [dt, T, N, Linf, w, Lab, Lbc, vmin, vmax, omega_max, acc_max, Kp, Kd, Ka, tau_v, tau_a, alpha_v, alpha_a, animate, animation_step] = config()
%% 1. Simulation parameters

dt = 0.02;
T = 0:dt:100;
N = numel(T);

Linf = 20;
w = 0.1;

Lab = 10;
Lbc = 6;

% Linear velocity limits
vmin = 0.1;
vmax = 8;

% Control input limits
omega_max = 2;
acc_max = 3;

% Controller gains
Kp = [1, 1, 1];
Kd = [2, 2, 2];
Ka = [1, 1, 1];

% Low-pass filter time constants
tau_v = 0.15;
tau_a = 0.25;

alpha_v = dt/(tau_v + dt);
alpha_a = dt/(tau_a + dt);

% Animation settings
animate = true;
animation_step = 10;


end
