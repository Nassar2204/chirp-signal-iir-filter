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
%____Task 1B____
figure;
window_len = round(Fs_ct * 0.01);    % 10ms window
overlap    = round(window_len * 0.75);
nfft       = 2048;
spectrogram(x_ct, window_len, overlap, nfft, Fs_ct, 'yaxis');
title('Spectrogram of Combined CT Chirp Signal');
xlabel('Time (s)');
ylabel('Frequency (kHz)');
colorbar;
set(gca, 'FontName', 'Times New Roman');
