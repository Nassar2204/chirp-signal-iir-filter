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
%____Task 2B____
% Compute FFT length based on signal length:
N_fft = length(x_dt);
% Apply FFT and shift zero frequency to centre:
X_f = abs(fftshift(fft(x_dt, N_fft)));
Y_f = abs(fftshift(fft(y,    N_fft)));
% Convert frequency axis to kHz for readability:
freq_axis = linspace(-Fs_dt/2, Fs_dt/2, N_fft) / 1000;  % in kHz
figure;
subplot(2,1,1);
plot(freq_axis, X_f, 'Color', [0 0.4 0.8], 'LineWidth', 1.2);
xlabel('Frequency (kHz)'); ylabel('|X(f)|');
title('Frequency Spectrum of Input x(n)');
grid on;
set(gca, 'FontName', 'Times New Roman');
subplot(2,1,2);
plot(freq_axis, Y_f, 'Color', [0.8 0.2 0.2], 'LineWidth', 1.2);
xlabel('Frequency (kHz)'); ylabel('|Y(f)|');
title('Frequency Spectrum of Output y(n)');
grid on;
set(gca, 'FontName', 'Times New Roman');