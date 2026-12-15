% Experiment: why pivoting matters (tiny pivot 1e-17)
clear; close all; clc;

A = [1e-17, 1; 1, 1];
b = [1; 2];

x_nopivot = gauss_pivot(A, b, false);
x_pivot   = gauss_pivot(A, b);

fprintf('Without pivoting: x = [%.6f; %.6f]\n', x_nopivot(1), x_nopivot(2));
fprintf('With pivoting:    x = [%.6f; %.6f]\n', x_pivot(1), x_pivot(2));
fprintf('Residual without pivoting: %.2e\n', norm(A * x_nopivot - b));
fprintf('Residual with pivoting:    %.2e\n', norm(A * x_pivot - b));
