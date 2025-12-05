% OWN 3.22 (ii)

T = 6; 
w0 = 2*pi/T;              
t = linspace(-6,6,2001);  % 2 period

% coefficients vectors
ak = @(k) (k==0).*0 + (k~=0).* ( (2j./(pi*k)) .* sin(pi*k/2) .* sin(pi*k/6) );

Ms = [8, 20, 50]; 

figure;
for idx = 1:length(Ms)
    M = Ms(idx);
    ks = -M:M;
    a_vals = ak(ks);

    % partial sum
    xM = zeros(size(t));
    for n = 1:length(ks)
        xM = xM + a_vals(n) * exp(1j*ks(n)*w0*t);
    end
    xM = real(xM);

    subplot(length(Ms),1,idx);
    plot(t, xM, 'LineWidth', 1.3); hold on; grid on;
    xlim([-6 6]); ylim([-1.5 1.5]);
    xlabel('t'); ylabel('x_M(t)');
    title(['approximation with M = ' num2str(M)]);
end
