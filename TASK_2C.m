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
%____Task 2C____
% Define unit impulse input of length 100:
N_imp = 100;
delta = [1, zeros(1, N_imp-1)];
% Filter the impulse to obtain impulse response h(n):
h = filter(b, a, delta);
figure;
stem(0:N_imp-1, h, 'filled', ...
    'Color', [0 0.6 0.3], ...
    'MarkerSize', 4, 'LineWidth', 0.8);
xlabel('Sample Index n'); ylabel('h(n)');
title('Impulse Response h(n) of DT System');
grid on;
set(gca, 'FontName', 'Times New Roman');
