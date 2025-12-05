% DTFS problem: N=5

N = 5;
% know ak for k=1..5
ak = [exp(-1j*pi/3), 2*exp(1j*pi/6), 2*exp(-1j*pi/6), exp(1j*pi/3), 2];

% make coefficients periodic over -6..6
k_full = -6:6;
ak_full = zeros(size(k_full));
for i = 1:length(k_full)
    k_mod = mod(k_full(i)-1, N) + 1; 
    ak_full(i) = ak(k_mod);
end


magColor = [0.4 0.6 1];
phaseColor = [1 0.5 0.7];
sigColor = [0.3 0.8 0.5];

figure;
subplot(2,1,1);
stem(k_full, abs(ak_full), 'filled', 'Color', magColor, 'MarkerFaceColor', magColor);
xlabel('k'); ylabel('|a_k|'); title('magnitude of a_k'); grid on;

subplot(2,1,2);
stem(k_full, angle(ak_full), 'filled', 'Color', phaseColor, 'MarkerFaceColor', phaseColor);
xlabel('k'); ylabel('∠a_k (rad)'); title('phase of a_k'); grid on;

figure;
stem(n, real(x_rec), 'filled','Color',sigColor,'MarkerFaceColor',sigColor);
xlabel('n'); ylabel('x[n]'); title('reconstructed x[n]'); grid on;

