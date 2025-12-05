n = 0:50;
x = zeros(size(n));
x(1:21) = sin(pi*(0:20)/20);  % x[n] for 0 <= n <= 20, else 0

ya = halfvec(x);     % downsampled 
yb = twice(x);    % upsampled 

n_ya = 0:length(ya)-1;  
n_yb = 0:length(yb)-1;  
figure;

subplot(3,1,1);
stem(n, x, 'filled');
grid on; title('x[n]');
xlabel('n'); ylabel('x[n]');

subplot(3,1,2);
stem(n_ya, ya, 'filled');
grid on; title('ya[n]');
xlabel('n'); ylabel('ya[n]');

subplot(3,1,3);
stem(n_yb, yb, 'filled');
grid on; title('yb[n]');
xlabel('n'); ylabel('yb[n]');
