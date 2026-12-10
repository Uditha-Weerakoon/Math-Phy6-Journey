function I = comp_trap(f, a, b, n)
% COMP_TRAP  Composite trapezoid rule with n subintervals.
%   I = COMP_TRAP(f, a, b, n) approximates the integral of f over [a, b]
%   using n equal subintervals.
%
%   f must be a function handle, e.g. @(x) exp(-x.^2).

if n < 1 || n ~= round(n)
    error('comp_trap: n must be a positive integer.');
end

h = (b - a) / n;
S = f(a) + f(b);
for i = 1:n-1
    S = S + 2 * f(a + i * h);
end
I = h / 2 * S;
end
