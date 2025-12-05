clear; clf; close all; 

load('HW9.mat');
whos("-file", "HW9.mat");

a0 = mean(x);
disp(a0);
A = max(abs(x));
disp(A);
T = 0.01; % sec
Fs = 1/T;

T0 = 10.5;
f0 = 1/T0;


%Choose a section of 1000 consecutive data points in the time domain for the fft analysis.
%For simplicity, you can use fdomain.m provided, i.e. [X,f]=fdomain(x,Fs)and plot magnitude
%|𝑋| vs. f in Hz. Also include a plot of |X| vs. k (-500 to 499), the DFT index.

X_t = x(1:1000);
k = linspace(-500, 499, 1000);

[X,f]=fdomain(X_t,Fs);
[x,t]=tdomain(X,Fs)

figure;


subplot(4,1,1);
plot(f, abs(X),'LineWidth',1.5);
title('Mag response vs f');
xlabel('f');
ylabel('|X|');

% plot mag X
subplot(4,1,2);
plot( k,abs(X), 'LineWidth',1.5);
title('Mag response vs k');
xlabel('k');
ylabel('|X|');

L = 1000;
hw = hann(L);
X_hw = X .* hw;
% plot mag X
subplot(4,1,3);
plot( f,abs(X_hw), 'LineWidth',1.5);
title('Mag response vs k');
xlabel('k');
ylabel('|X|');

subplot(4,1,4);
plot( k,abs(X_hw), 'LineWidth',1.5);
title('Mag response vs k');
xlabel('k');
ylabel('|X|');

%figure;
%plot(t, abs(x), 'LineWidth', 1.5);
%title('vector');
%xlabel('t');
%ylabel('|X|');

% observed DTFS coefficients

% calculate DTFS coefficients
d = a0/A;
N0 = T0/.01;
N1 = d.*N0;
T1 = .01*N1;

k_1 = 1;
k_2 = 2;
k_3 = 3;
k_4 = 4;

a_1 = abs((A*sin(k_1*pi*d))/(N0* sin((k_1*pi)/N0)));
disp(a_1);
a_2 = abs((A*sin(k_2*pi*d))/(N0* sin((k_2*pi)/N0)));
disp(a_2);
a_3 = abs((A*sin(k_3*pi*d))/(N0* sin((k_3*pi)/N0)));
disp(a_3);
a_4 = abs((A*sin(k_4*pi*d))/(N0* sin((k_4*pi)/N0)));
disp(a_4);

% a_1 = 1.4235;
% a_2 = 0.6367;
% a_3 = 0.0947;
% a_4 = 0.3819;