% LTI_response_demo.m
% Compute y2(t) for x2(t) = x1(t) - x1(t-2) given y1(t) (response to x1).
% Usage: run script. Replace the y1 definition with your actual y1(t) if available.

clear; close all; clc;

%% sampling / time axis
dt = 0.01;              % sampling interval (seconds) - adjust if you have specific sampling
tmin = -1; tmax = 6;    % time window to display
t = tmin:dt:tmax;
N = numel(t);

%% define x1(t) = u(t) - u(t-2)  (unit pulse on [0,2) )
x1 = double(t >= 0 & t < 2);

%% build x2(t) = x1(t) - x1(t-2)
shift_time = 2;                        % shift amount in seconds
Nshift = round(shift_time/dt);         % integer number of samples to shift (rounded)
x1_shift = shift_signal(x1, Nshift);
x2 = x1 - x1_shift;

%% ============================
%% === DEFINE y1(t) HERE:  ===
%% ============================
% Replace the following block with your actual y1(t) (sampled at the same t vector),
% e.g. if you have measured samples put them into variable y1 (same length as t).
% --- Default illustrative y1 (ramp 0->2 on [0,2], then constant 2 afterward) ---
y1 = zeros(size(t));
idx = (t >= 0 & t <= 2);
y1(idx) = t(idx);      % ramp from 0 to 2 (y1(t)=t for 0<=t<=2)
y1(t > 2) = 2;         % constant 2 after t>2
% ---------------------------------------------------------------------------

% If you have an actual vector y1_measured, overwrite: y1 = y1_measured;

%% Compute y2 using LTI property (superposition)
y1_shift = shift_signal(y1, Nshift);
y2 = y1 - y1_shift;

%% Optional: estimate impulse response h by least squares and compute y2 by convolution
do_estimate_h = true;
if do_estimate_h
    % choose length for h (in samples). Increase if the true h is longer.
    Lh = round(2/dt) + 200;   % heuristic; adjust as needed
    % Build convolution matrix T such that T * h = y1'
    T = zeros(N, Lh);
    for row = 1:N
        for col = 1:Lh
            k = row - col + 1;
            if k >= 1 && k <= N
                T(row, col) = x1(k);
            end
        end
    end
    % Solve least-squares for h (regular least squares)
    h_est = T \ y1(:);           % column vector
    % compute y2 via conv(h_est, x2)
    y2_conv_full = conv(h_est', x2);
    y2_conv = y2_conv_full(1:N); % truncate to same time window
else
    y2_conv = [];
    h_est = [];
end

%% PLOTS
figure('Units','normalized','Position',[0.05 0.05 0.9 0.75]);

subplot(3,1,1);
plot(t, x1, 'LineWidth', 1.8); hold on;
plot(t, x2, 'LineWidth', 1.2);
xlabel('t (s)'); ylabel('Amplitude'); title('Inputs: x_1(t) and x_2(t)');
legend('x_1(t)','x_2(t)','Location','Best'); grid on; xlim([tmin tmax]);

subplot(3,1,2);
plot(t, y1, 'LineWidth', 1.8); hold on;
plot(t, y1_shift, '--','LineWidth', 1.2);
xlabel('t (s)'); ylabel('Amplitude'); title('Given response y_1(t) and shifted copy y_1(t-2)');
legend('y_1(t)','y_1(t-2)','Location','Best'); grid on; xlim([tmin tmax]);

subplot(3,1,3);
plot(t, y2, 'k', 'LineWidth', 1.8); hold on;
if do_estimate_h
    plot(t, y2_conv, '--r', 'LineWidth', 1.1);
    legend('y_2(t) = y_1(t)-y_1(t-2)','y_2(t) from conv via estimated h','Location','Best');
else
    legend('y_2(t) = y_1(t)-y_1(t-2)','Location','Best');
end
xlabel('t (s)'); ylabel('Amplitude'); title('Computed output y_2(t)');
grid on; xlim([tmin tmax]);

% annotate key times
for tp = [0 2 4]
    [~, idx] = min(abs(t - tp));
    subplot(3,1,3);
    plot(t(idx), y2(idx), 'ro', 'MarkerFaceColor','r');
    text(t(idx)+0.04, y2(idx), sprintf('  t=%.0f, y_2=%.3g', tp, y2(idx)));
end

%% Print a few numeric values for reference
fprintf('y2( t=0 )  = %.4g\n', y2( find(abs(t-0) < 1e-9, 1) )); % exact at t=0 only if grid matches
fprintf('y2( t=2 )  = %.4g (at nearest sample)\n', y2( find(abs(t-2) == min(abs(t-2)), 1) ));
fprintf('y2( t=4 )  = %.4g (at nearest sample)\n', y2( find(abs(t-4) == min(abs(t-4)), 1) ));

%% Optional: visualize estimated impulse response
if do_estimate_h
    figure('Name','Estimated impulse response h(t)','NumberTitle','off');
    th = (0:(numel(h_est)-1))*dt;
    plot(th, h_est, 'LineWidth',1.5);
    xlabel('t (s)'); ylabel('h_{est}(t)'); grid on;
    title('Estimated impulse response (least squares from x_1 -> y_1)');
end

%% === helper local function =================================================
function yshift = shift_signal(y, Nshift)
% SHIFT_SIGNAL - integer-sample shift to the right by Nshift samples (Nshift>=0).
%   yshift = shift_signal(y, Nshift)
% For Nshift positive: yshift(t) = 0 for t < shift, yshift(t+shift) = y(t)
% Works for row or column vectors.
    if isempty(y)
        yshift = y;
        return
    end
    was_col = iscolumn(y);
    y = y(:).';   % make row
    if Nshift >= 0
        yshift_row = [zeros(1, Nshift), y(1:end-Nshift)];
    else
        nneg = -Nshift;
        yshift_row = [y(nneg+1:end), zeros(1, nneg)];
    end
    if was_col
        yshift = yshift_row.';
    else
        yshift = yshift_row;
    end
end
