function I = comp_simp_threeeighth(f, a, b, n)
% COMP_SIMP_THREEEIGHTH  Composite Simpson 3/8 rule with n subintervals.
%   I = COMP_SIMP_THREEEIGHTH(f, a, b, n) approximates the integral of f
%   over [a, b]. n must be a positive multiple of 3.
%
%   f must be a function handle, e.g. @(x) exp(-x.^2).

if n < 3 || n ~= round(n) || mod(n, 3) ~= 0
    error('comp_simp_threeeighth: n must be a positive multiple of 3.');
end

h = (b - a) / n;
sum1 = 0;   % interior points with weight 3
sum2 = 0;   % interior points with weight 2 (every third point)

for i = 1:n-1
    x = a + i * h;
    if mod(i, 3) == 0
        sum2 = sum2 + f(x);
    else
        sum1 = sum1 + f(x);
    end
end

I = 3 * h / 8 * (f(a) + 3 * sum1 + 2 * sum2 + f(b));
end
