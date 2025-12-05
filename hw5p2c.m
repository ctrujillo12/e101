clear; close all; clc;

M = 25;             % num of harmonics
T0 = 1;             % period
w0 = 2*pi/T0;       % fundamental freq
t = -2:0.001:2;     

wn = 15*pi;         % natural freq
alpha = wn^2;       % gain

% harmonics
kvec = -M:M;
wk = kvec * w0;

% get fourier coefficients
ak = zeros(size(kvec));
for idx = 1:length(kvec)
    k = kvec(idx);
    if k ~= 0 && mod(abs(k),2)==1     % odd k
        ak(idx) = -1j * 2/(pi*k);     % same as a_k = 2/(j*pi*k)
    else
        ak(idx) = 0;
    end
end

zetas = [0.05, 0.5, 1];
figure;
for z = 1:length(zetas)
    zeta = zetas(z);

    % freq response for each harmonic
    Hk = alpha ./ (wn^2 - (wk).^2 + 1j*(2*zeta*wn.*wk));

    % give coefficients
    bk = Hk .* ak;

    % reconstruct y(t) 
    yM = zeros(size(t));
    for idx = 1:length(kvec)
        k = kvec(idx);
        yM = yM + bk(idx) * exp(1j*k*w0*t);
    end
    yM = real(yM);

    % plot
    subplot(length(zetas),1,z);
    plot(t,yM,'LineWidth',1.5);
    grid on;
    xlabel('Time (s)');
    ylabel('y(t)');
    title(['Output y(t) for \zeta = ', num2str(zeta)]);
end
