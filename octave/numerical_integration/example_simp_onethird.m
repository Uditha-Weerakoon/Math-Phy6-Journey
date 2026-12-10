% Example: Simpson 1/3 rule for exp(-x^2) on [1, 3]
clear; close all; clc;

f = @(x) exp(-x.^2);
a = 1; b = 3;

I = simp_onethird(f, a, b);
I_exact = sqrt(pi)/2 * (erf(3) - erf(1));

fprintf('Simpson 1/3 estimate: %.6f\n', I);
fprintf('Exact value:          %.6f\n', I_exact);
fprintf('Absolute error:       %.6f\n', abs(I - I_exact));
