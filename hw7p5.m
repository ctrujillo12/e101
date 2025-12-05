clear; close all; clc;

wc = pi/8;          % cutoff freq
Ms = [16, 32, 64];  % truncation values

figure;
for i = 1:length(Ms)
    M = Ms(i);
    n = -M:M;
    
    % ideal impulse response
    h = sin(wc * n) ./ (pi * n);
    h(M+1) = wc/pi;  
    
    % felay for causal
    h = [zeros(1, M), h];  
    
    % freq response
    [H, w] = freqz(h, 1, 1024);
    
    % plot 
    subplot(2,1,1);
    plot(w, abs(H), 'LineWidth', 1.2, ...
         'DisplayName', sprintf('M = %d', M)); hold on;
   
    subplot(2,1,2);
    plot(w, unwrap(angle(H)), 'LineWidth', 1.2, ...
         'DisplayName', sprintf('M = %d', M)); hold on;
end

% format
subplot(2,1,1);
title('Mag response');
xlabel('\omega (rad/sample)');
ylabel('|H(e^{j\omega})|');
legend('Location', 'best'); grid on;

subplot(2,1,2);
title('Phase response');
xlabel('\omega (rad/sample)');
ylabel('\angle H(e^{j\omega}) [rad]');
legend('Location', 'best'); grid on;
