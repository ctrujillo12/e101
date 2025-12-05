clear; clc; close all;

N = 11;  % odd filter length
omega = linspace(-pi, pi, 2000);

% freq response
H = (1/N) * (sin(omega * N / 2) ./ sin(omega / 2)) .* exp(-1j * omega * (N - 1) / 2);
H(isnan(H)) = 1;  % handle div by 0

magH = abs(H);
phaseH = angle(H);

% plot
figure;

subplot(2,1,1);
plot(omega, magH, 'LineWidth', 1.2);
xlabel('\omega (rad/sample)');
ylabel('|H(e^{j\omega})|');
title(['Mag response N = ', num2str(N)]);
grid on; xlim([-pi pi]);

subplot(2,1,2);
plot(omega, unwrap(phaseH), 'LineWidth', 1.2);
xlabel('\omega (rad/sample)');
ylabel('\angle H(e^{j\omega}) [rad]');
title('Phase response');
grid on; xlim([-pi pi]);
