% part (a)

w = linspace(-3*pi, 3*pi, 1000);  

% H(e^jw) for new system
H_new = 1 ./ (1 + 0.25*exp(-1j*w));

% H(e^jw) for old system
H_old = 1 ./ (1 - 0.25*exp(-1j*w));

% plot mags
figure;
plot(w, abs(H_new), 'b', 'LineWidth', 1.5); hold on;
plot(w, abs(H_old), 'r', 'LineWidth', 1.5);
xlabel('\omega'); ylabel('|H(e^{j\omega})|');
legend('New system (+1/4)', 'Old system (-1/4)');
title('Magnitude responses');
grid on;


% part (b)

% freqs
w1 = pi/2;
w2 = pi/4;

% get freq response
Hw1_n = 1 / (1 + 0.25*exp(-1j*w1));
Hw2_n = 1 / (1 + 0.25*exp(-1j*w2));

% make y[n] from scaled cosines
n = 0:30;
y = abs(Hw1_n)*cos(w1*n + angle(Hw1_n)) + ...
    abs(Hw2_n)*cos(w2*n + angle(Hw2_n));

figure;
stem(n, y, 'filled');
xlabel('n'); ylabel('y[n]');
title('Output response to input cosines (new system)');
grid on;

% show freq responses numerically
disp('New system:');
fprintf('|H(pi/2)| = %.4f, angle = %.2f deg\n', abs(Hw1_n), angle(Hw1_n)*180/pi);
fprintf('|H(pi/4)| = %.4f, angle = %.2f deg\n', abs(Hw2_n), angle(Hw2_n)*180/pi);