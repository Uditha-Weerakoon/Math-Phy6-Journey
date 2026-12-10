function I = simp_threeeighth(f, a, b)
% SIMP_THREEEIGHTH  Single-interval Simpson 3/8 rule.
%   I = SIMP_THREEEIGHTH(f, a, b) approximates the integral of f from a
%   to b by fitting a cubic through four equally spaced points.
%
%   f must be a function handle, e.g. @(x) exp(-x.^2).

h = (b - a) / 3;
c1 = a + h;
c2 = a + 2 * h;
I = 3 * h / 8 * (f(a) + 3 * f(c1) + 3 * f(c2) + f(b));
end
