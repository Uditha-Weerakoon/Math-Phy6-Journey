% Example: midpoint rule for the integral of exp(-x^2) from 0 to 2
clear; close all; clc;

f = @(x) exp(-x.^2);
a = 0; b = 2;

I = midpoint(f, a, b);
I_exact = sqrt(pi)/2 * erf(2);

fprintf('Midpoint estimate: %.6f\n', I);
fprintf('Exact value:       %.6f\n', I_exact);
fprintf('Absolute error:    %.6f\n', abs(I - I_exact));
