% Parameters
M = 25;
T0 = 1; 
w0 = 2*pi/T0; 
t = linspace(-2,2,2000); % time vector

% Compute truncated Fourier series
xM = zeros(size(t));
for k = -M:M
    if k ~= 0
        ak = (1/(1j*pi*k))*(1 - (-1)^k);
    else
        ak = 0;
    end
    xM = xM + ak*exp(1j*k*w0*t);
end

% Plot
figure;
plot(t, real(xM), 'LineWidth',1.5);
xlabel('t (s)'); ylabel('x_M(t)');
title('Approximate Square Wave using M=25 Fourier Terms');
grid on;
