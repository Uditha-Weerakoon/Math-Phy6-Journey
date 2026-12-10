function I = comp_simp_onethird(f, a, b, n)
% COMP_SIMP_ONETHIRD  Composite Simpson 1/3 rule with n subintervals.
%   I = COMP_SIMP_ONETHIRD(f, a, b, n) approximates the integral of f
%   over [a, b]. n must be a positive even integer.
%
%   f must be a function handle, e.g. @(x) exp(-x.^2).

if n < 2 || n ~= round(n) || mod(n, 2) ~= 0
    error('comp_simp_onethird: n must be a positive even integer.');
end

h = (b - a) / n;
S = f(a);

for i = 1:2:n-1          % odd points, weight 4
    S = S + 4 * f(a + i * h);
end
for i = 2:2:n-2          % even interior points, weight 2
    S = S + 2 * f(a + i * h);
end

S = S + f(b);
I = h * S / 3;
end
