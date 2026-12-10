function I = simp_onethird(f, a, b)
% SIMP_ONETHIRD  Single-interval Simpson 1/3 rule.
%   I = SIMP_ONETHIRD(f, a, b) approximates the integral of f from a to b
%   by fitting a parabola through f(a), f(c) and f(b), c = (a+b)/2.
%
%   f must be a function handle, e.g. @(x) exp(-x.^2).

c = (a + b) / 2;
h = (b - a) / 2;
I = h / 3 * (f(a) + 4 * f(c) + f(b));
end
