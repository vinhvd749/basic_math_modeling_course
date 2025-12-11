function y = piecewiseLine(x,t0,x0,k1,k2)
% PIECEWISELINE   A line made of two pieces

y = zeros(size(x));

% This example includes a for-loop and if statement
% purely for example purposes.
for i = 1:length(x)
    if x(i) < x0
        y(i) = t0 + k1.*(x(i)/(1-x(i)));
    else
        y(i) = t0 + k1.*(x0/(1-x0)) + k2.*(x(i)-x0);
    end
end
end