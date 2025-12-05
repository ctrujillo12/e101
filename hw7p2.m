clear; clc; close all;

% Frequency vector (extended range)
omega = linspace(-2.5*pi, 4.5*pi, 2500);

% --- Define X(e^{jw}) as a periodic triangular function ---
X = zeros(size(omega));
for k = -3:3   % cover enough 2π periods for visualization
    X = X + max(1 - 2*abs(omega - 2*pi*k)/pi, 0);
end

% --- Step 1: Create the shifted copies of X(e^{jw}) ---
X_shift_right = interp1(omega, X, omega - pi, 'linear', 0); % X(w - π)
X_shift_left  = interp1(omega, X, omega + pi, 'linear', 0); % X(w + π)

% --- Step 2: Compute W(e^{jw}) = ½[X(w - π) + X(w + π)] ---
W = 0.5 * (X_shift_right + X_shift_left);

% --- Plot ---
figure('Color','w','Position',[100 100 900 700]);

% Original X(e^{jw})
subplot(3,1,1);
plot(omega, X, 'LineWidth',1.6);
title('Original Spectrum: X(e^{j\omega})');
xlim([-2.5*pi 4.5*pi]);
ylim([0 1.1]);
grid on;
xticks(-2.5*pi:pi:4.5*pi);
xticklabels({'-2.5π','-1.5π','-0.5π','0.5π','1.5π','2.5π','3.5π','4.5π'});
ylabel('Magnitude');

% Shifted copies
subplot(3,1,2);
plot(omega, X_shift_right, 'r', 'LineWidth',1.6); hold on;
plot(omega, X_shift_left, 'b', 'LineWidth',1.6);
title('Shifted Copies:  X(e^{j(\omega - π)}) (red)  and  X(e^{j(\omega + π)}) (blue)');
xlim([-2.5*pi 4.5*pi]);
ylim([0 1.1]);
grid on;
xticks(-2.5*pi:pi:4.5*pi);
xticklabels({'-2.5π','-1.5π','-0.5π','0.5π','1.5π','2.5π','3.5π','4.5π'});
ylabel('Magnitude');
legend({'X(e^{j(\omega - π)})','X(e^{j(\omega + π)})'},'Location','northeast');

% Final result W(e^{jw})
subplot(3,1,3);
plot(omega, W, 'm','LineWidth',1.8);
title('Final Spectrum:  W(e^{j\omega}) = ½[X(e^{j(\omega - π)}) + X(e^{j(\omega + π)})]');
xlim([-2.5*pi 4.5*pi]);
ylim([0 1.1]);
grid on;
xticks(-2.5*pi:pi:4.5*pi);
xticklabels({'-2.5π','-1.5π','-0.5π','0.5π','1.5π','2.5π','3.5π','4.5π'});
xlabel('\omega (rad/sample)');
ylabel('Magnitude');

sgtitle('Fourier Transform Modulation Steps:  w[n] = x[n] cos(\pi n)');

