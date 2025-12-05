M = 25;
T0 = 1; 
w0 = 2*pi/T0; 
t = linspace(-2,2,2000); 

% do fourier series
xM = zeros(size(t));
for k = -M:M
    if k ~= 0
        ak = (1/(1j*pi*k))*(1 - (-1)^k);
    else
        ak = 0;
    end
    xM = xM + ak*exp(1j*k*w0*t);
end

% plot
figure;
plot(t, real(xM), 'LineWidth',1.5);
xlabel('t (s)'); ylabel('x_M(t)');
title('Approximate square wave with M=25 fourier terms');
grid on;
