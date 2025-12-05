% Write a MATLAB function y=half(x) that removes every other element of an
% arbitrary length vector of values x. In discrete-time notation, the process is de-
% scribed by ya[n] = x[2n], where index n starts at 0.


function y = halfvec(x)
    y = x(1:2:end);
end