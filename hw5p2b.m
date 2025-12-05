wn = 15*pi; 
alpha = wn^2; 
zeta = 0.5;
w = linspace(-100,100,2000); 

% freq response
H = alpha ./ (wn^2 - w.^2 + 2*zeta*1j*w*wn);

% plot mag/phase
figure;
subplot(2,1,1);
plot(w, abs(H),'LineWidth',1.5);
xlabel('\omega (rad/s)'); ylabel('|H(j\omega)|');
title('Magnitude response');
grid on;

subplot(2,1,2);
plot(w, angle(H),'LineWidth',1.5);
xlabel('\omega (rad/s)'); ylabel('∠H(j\omega) (rad)');
title('Phase response');
grid on;
