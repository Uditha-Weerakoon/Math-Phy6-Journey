function I = comp_midpoint(f, a, b, n)
% COMP_MIDPOINT  Composite midpoint rule with n subintervals.
%   I = COMP_MIDPOINT(f, a, b, n) approximates the integral of f over
%   [a, b] using n equal subintervals and f evaluated at their midpoints.
%
%   f must be a function handle that accepts a vector, e.g. @(x) exp(-x.^2).

h = (b - a) / n;
S = 0;
for i = 1:n
    x = a + (i - 0.5) * h;
    S = S + f(x);
end
I = h * S;
end