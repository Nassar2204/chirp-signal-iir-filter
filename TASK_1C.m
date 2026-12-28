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
%____Task 1C____
Fs_dt = 160000;        % Sampling frequency (Hz)
x_dt = resample(x_ct, Fs_dt, Fs_ct);

% Sample index
n = 0 : length(x_dt) - 1;

figure;
stem(n(1:300), x_dt(1:300), 'filled', ...
    'Color', [0 0.4 0.8], ...
    'MarkerSize', 2, ...
    'LineWidth', 0.8);
xlabel('Sample Index n');
ylabel('Amplitude');
title('Discrete Time Signal x(n) sampled at Fs = 160000 Hz');
grid on;
set(gca, 'FontName', 'Times New Roman');
