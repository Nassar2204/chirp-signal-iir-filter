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
%____Task 2E____
% Compute frequency response using 1024 points
N_freq = 1024;
[H, w] = freqz(b, a, N_freq, Fs_dt);
% Plot magnitude in dB and phase in degrees
figure;
subplot(2,1,1);
plot(w/1000, 20*log10(abs(H)), 'Color', [0 0.4 0.8], 'LineWidth', 1.5);
xlabel('Frequency (kHz)'); ylabel('Magnitude (dB)');
title('Frequency Response - Magnitude');
grid on;
set(gca, 'FontName', 'Times New Roman');
subplot(2,1,2);
plot(w/1000, angle(H)*180/pi, 'Color', [0.8 0.2 0.2], 'LineWidth', 1.5);
xlabel('Frequency (kHz)'); ylabel('Phase (degrees)');
title('Frequency Response - Phase');
grid on;
set(gca, 'FontName', 'Times New Roman');