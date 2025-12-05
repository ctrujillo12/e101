%component values
% stage 1
R1_1 = 270e3;
R2_1 = 47e3;
C1_1 = 0.22e-6;
C2_1 = 0.10e-6;

% stage 2
R1_2 = 100e3;
R2_2 = 27e3;
C1_2 = 1e-6;
C2_2 = 0.10e-6;

% transfer fns
% stage 1
a0_1 = R1_1 * R2_1 * C1_1 * C2_1;
a1_1 = (R1_1 + R2_1) * C2_1;
num1 = 1;
den1 = [a0_1 a1_1 1];
H1 = tf(num1, den1);

% stage 2
a0_2 = R1_2 * R2_2 * C1_2 * C2_2;
a1_2 = (R1_2 + R2_2) * C2_2;
num2 = 1;
den2 = [a0_2 a1_2 1];
H2 = tf(num2, den2);

%whole filter
Htot = series(H1, H2);

% compute magnitude curve manually
w = logspace(-1, 3, 5000);   % 0.1 Hz to 1000 Hz (rad/s domain)
[mag,~] = bode(Htot, w);
mag = squeeze(mag);
mag_db = 20*log10(mag);
f = w/(2*pi);

% find -3.01 dB cutoff for passband edge
[~, idx] = min(abs(mag_db + 3.01));
fp_meas = f(idx);

fprintf("Measured passband edge fp ≈ %.3f Hz\n", fp_meas);

figure; 
semilogx(f, mag_db, 'LineWidth', 2); hold on; grid on;
xlabel("Freq (Hz)");
ylabel("Mag (dB)");
title("Sallen key 4th order low pass filter");

% highlight -3.01 dB
plot(fp_meas, mag_db(idx), 'ro', 'MarkerSize', 10, 'LineWidth', 2);
yline(-3, '--r', '-3 dB');
