f1 = 2000;
f2 = 8000;
f3 = 15000;
k1 = 4 * f1;
k2 = 4 * f2;
k3 = 4 * f3;
Fs_ct = 200000;
T = 1;
t = 0 : 1/Fs_ct : T - 1/Fs_ct;

A1 = 0.5;   A2 = -0.5;   A3 = 0.9;

c1 = A1 * chirp(t, f1, T, f1 + k1);
c2 = A2 * chirp(t, f2, T, f2 + k2);
c3 = A3 * chirp(t, f3, T, f3 + k3);
x_ct = c1 + c2 + c3;
%____Task 2D____
% Define unit step input of length 100:
N_step = 100;
u = ones(1, N_step);
% Filter the step input to obtain step response s(n):
s = filter(b, a, u);
figure;
stem(0:N_step-1, s, 'filled', ...
    'Color', [0.8 0.5 0.0], ...
    'MarkerSize', 4, 'LineWidth', 0.8);
xlabel('Sample Index n'); ylabel('s(n)');
title('Step Response s(n) of DT System');
grid on;
set(gca, 'FontName', 'Times New Roman');
