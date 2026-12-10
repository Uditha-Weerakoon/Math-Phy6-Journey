% Example: composite midpoint rule for exp(-x^2) on [0, 2]
clear; close all; clc;

f = @(x) exp(-x.^2);
a = 0; b = 2; n = 12;

I = comp_midpoint(f, a, b, n);
I_exact = sqrt(pi)/2 * erf(2);

fprintf('n = %d\n', n);
fprintf('Midpoint estimate: %.8f\n', I);
fprintf('Exact value:       %.8f\n', I_exact);
fprintf('Absolute error:    %.2e\n', abs(I - I_exact));