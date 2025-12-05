fp = 10;              % Hz
wc = 2*pi*fp;         % rad/s

%analog damping values from pole angles
zeta1 = 0.382683;    % cos(112.5°) * (-1)
zeta2 = 0.923880;    % cos(157.5°) * (-1)

a1 = 2*zeta1;        % = 0.765366
a2 = 2*zeta2;        % = 1.847760

%2nd order sections
num1 = wc^2;
den1 = [1 (a1*wc) wc^2];

num2 = wc^2;
den2 = [1 (a2*wc) wc^2];

%total transfer function
num = conv(num1, num2);
den = conv(den1, den2);

H = tf(num, den);
disp('H(s) = ');
H

%bode plot
figure;
bode(H)
grid on;
title('4th order butterworth low pass filter, f_p = 10 Hz')
