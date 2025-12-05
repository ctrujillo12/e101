% Write a MATLAB function y=twice(x) that adds an additional element between
% neighboring elements of an arbitrary length vector x (where index n starts at
% 0). The additional elements are equal to the average value of their neighboring
% elements

function y = twice(x)
    N = length(x);
    y = zeros(1, 2*N-1);   
    
    % even-copy og samples
    y(1:2:end) = x;
    
    % odd-insert averages
    for k = 1:N-1
        y(2*k) = (x(k) + x(k+1)) / 2;
    end
end