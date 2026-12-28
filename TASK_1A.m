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
%____Task 1A____
figure;
subplot(3,1,1);
plot(t, c1, 'Color', [0 0.4 0.8]);
title('Component 1: 2000 Hz Chirp'); xlabel('Time (s)'); ylabel('Amplitude');
xlim([0 0.05]); grid on;
set(gca, 'FontName', 'Times New Roman');

subplot(3,1,2);
plot(t, c2, 'Color', [0 0.4 0.8]);
title('Component 2: 8000 Hz Chirp'); xlabel('Time (s)'); ylabel('Amplitude');
xlim([0 0.05]); grid on;
set(gca, 'FontName', 'Times New Roman');

subplot(3,1,3);
plot(t, c3, 'Color', [0 0.4 0.8]);
title('Component 3: 15000 Hz Chirp'); xlabel('Time (s)'); ylabel('Amplitude');
xlim([0 0.05]); grid on;
set(gca, 'FontName', 'Times New Roman');
