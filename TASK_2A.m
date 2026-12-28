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
%____Task 2A____
% Define filter coefficients within the range of -1 to 1
fA1 = 0.5;      % coefficient for y(n-1)
fA2 = -0.3;     % coefficient for y(n-2)
fA3 = 0.7;      % coefficient for x(n-1)
% Numerator and denominator of transfer function H(z):
b = [1, fA3];           % numerator:   1 + fA3*z^-1
a = [1, -fA1, -fA2];   % denominator: 1 - fA1*z^-1 - fA2*z^-2
% Check stability
% Verify system stability - all poles must be inside the unit circle:
poles = abs(roots(a));
disp('Pole magnitudes (must all be < 1 for stability):');
disp(poles);
% Compute output
% Apply IIR filter to discrete time input signal:
y = filter(b, a, x_dt);
figure;
subplot(2,1,1);
stem(n(1:300), x_dt(1:300), 'filled', ...
    'Color', [0 0.4 0.8], ...
    'MarkerSize', 2, 'LineWidth', 0.8);
xlabel('Sample Index n'); ylabel('Amplitude');
title('Input x(n) - First 300 Samples');
grid on;
set(gca, 'FontName', 'Times New Roman');
subplot(2,1,2);
stem(n(1:300), y(1:300), 'filled', ...
    'Color', [0.8 0.2 0.2], ...
    'MarkerSize', 2, 'LineWidth', 0.8);
xlabel('Sample Index n'); ylabel('Amplitude');
title('Output y(n) - First 300 Samples');
grid on;
set(gca, 'FontName', 'Times New Roman');
