zeta = 0.923879532;      % damping factor for 4th-order Butterworth stage
C1 = 0.22e-6;            % 0.22 μF
C2 = 0.10e-6;            % 0.10 μF
fp = 10;                 % cutoff frequency in Hz
wc = 2*pi*fp;            % rad/s

%compute K = R1*R2
K = 1 / (wc^2 * C1 * C2);

%compute S = R1 + R2
S = 2*zeta / (wc * C2);

%solve quadratic: t^2 - S*t + K = 0
coeffs = [1, -S, K];
roots_R = roots(coeffs);

R1 = roots_R(1);
R2 = roots_R(2);

fprintf("Computed values:\n");
fprintf("K = R1*R2 = %.10e ohm^2\n", K);
fprintf("S = R1+R2 = %.10e ohms\n\n", S);

fprintf("Solutions to quadratic:\n");
fprintf("R1 = %.4f ohms\n", R1);
fprintf("R2 = %.4f ohms\n", R2);
