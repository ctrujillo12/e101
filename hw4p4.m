% OWN 3.28 Part (ii) 

N = 12; % period
k = 0:N-1;
ak = zeros(size(k));

% coefficients
ak(1+1)  = -1j/4;  % k=1
ak(11+1) =  1j/4;  % k=11
ak(7+1)  = -1j/4;  % k=7
ak(5+1)  =  1j/4;  % k=5

% cute pastel
magColor = [0.4 0.6 1];   
phaseColor = [1 0.5 0.7];
recColor = [0.3 0.8 0.5]; 
origColor = [1 0.7 0.4];  

figure;

% magnitude
subplot(3,1,1);
stem(k, abs(ak), 'filled', 'Color', magColor, 'MarkerFaceColor', magColor);
grid on;
xlabel('k'); ylabel('|a_k|');
title('magnitude');

% phase
subplot(3,1,2);
stem(k, angle(ak), 'filled', 'Color', phaseColor, 'MarkerFaceColor', phaseColor);
grid on;
xlabel('k'); ylabel('angle a_k (rad)');
title('phase');

% reconstruction
n = 0:35;
x_rec = zeros(size(n));
for idx = 1:length(k)
    x_rec = x_rec + ak(idx) * exp(1j*2*pi*(k(idx))/N * n);
end
x_orig = sin(2*pi*n/3) .* cos(pi*n/2);

subplot(3,1,3);
stem(n, real(x_rec), 'Color', recColor, 'MarkerFaceColor', recColor);
hold on;
plot(n, x_orig, 'o--','Color', origColor,'MarkerSize',5,'MarkerFaceColor',origColor);
xlabel('n'); ylabel('x[n]');
legend('reconstructed','original','Location','best','FontSize',8);
title('reconstruction');
grid on;
