% Example: composite Simpson 3/8 rule for exp(-x^2) on [1, 3]
clear; close all; clc;

f = @(x) exp(-x.^2);
a = 1; b = 3; n = 12;

I = comp_simp_threeeighth(f, a, b, n);
I_exact = sqrt(pi)/2 * (erf(3) - erf(1));

fprintf('n = %d\n', n);
fprintf('Simpson 3/8 estimate: %.10f\n', I);
fprintf('Exact value:          %.10f\n', I_exact);
fprintf('Absolute error:       %.2e\n', abs(I - I_exact));
