% Example: Gaussian elimination with partial pivoting
clear; close all; clc;

A = [1.0000, 1.0000; 0.0003, 3.0000];
b = [1.0000; 2.0001];

x = gauss_pivot(A, b);
fprintf('--- Normal order ---\n');
fprintf('x1 = %.6f\n', x(1));
fprintf('x2 = %.6f\n', x(2));
fprintf('Check |A*x - b|: %.2e\n\n', norm(A * x - b));

% Same system with the equations swapped
A2 = A([2 1], :);
b2 = b([2 1]);
x2 = gauss_pivot(A2, b2);
fprintf('--- Swapped order ---\n');
fprintf('x1 = %.6f\n', x2(1));
fprintf('x2 = %.6f\n', x2(2));
fprintf('Check |A2*x2 - b2|: %.2e\n\n', norm(A2 * x2 - b2));

% Zero in the pivot position: needs pivoting
A3 = [0, 1; 1, 1];
b3 = [1; 2];
fprintf('--- Zero pivot, with pivoting ---\n');
x3 = gauss_pivot(A3, b3);
fprintf('x = [%.4f; %.4f]\n', x3(1), x3(2));
try
    gauss_pivot(A3, b3, false);
catch err
    fprintf('Without pivoting: %s\n', err.message);
end
