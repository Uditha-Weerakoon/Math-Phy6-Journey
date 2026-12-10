% Example: Simpson 3/8 rule for exp(-x^2) on [1, 3]
clear; close all; clc;

f = @(x) exp(-x.^2);
a = 1; b = 3;

I = simp_threeeighth(f, a, b);
I_exact = sqrt(pi)/2 * (erf(3) - erf(1));

fprintf('Simpson 3/8 estimate: %.6f\n', I);
fprintf('Exact value:          %.6f\n', I_exact);
fprintf('Absolute error:       %.6f\n', abs(I - I_exact));
