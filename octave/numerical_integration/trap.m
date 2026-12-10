function I = trap(f, a, b)
% TRAP  Single-interval trapezoid rule.
%   I = TRAP(f, a, b) approximates the integral of f from a to b
%   using the average of f at the two endpoints.
%
%   f must be a function handle, e.g. @(x) exp(-x.^2).

I = (b - a) / 2 * (f(a) + f(b));
end
