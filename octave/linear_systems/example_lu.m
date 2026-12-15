% Example: solve A*x = b with LU decomposition (with pivoting)
clear; close all; clc;

A = [3, -0.1, -0.2; 0.1, 7, -0.3; 0.3, -0.2, 10];
b = [7.85; -19.3; 71.4];

% Step 1: factorise, P*A = L*U
[L, U, P] = lu(A);

% Step 2: forward substitution, L*y = P*b
y = forward_sub(L, P * b);

% Step 3: back substitution, U*x = y
x = back_sub(U, y);

disp('L ='); disp(L);
disp('U ='); disp(U);
disp('x ='); disp(x);

fprintf('Check |P*A - L*U|: %.2e\n', norm(P * A - L * U));
fprintf('Check |A*x - b|:   %.2e\n', norm(A * x - b));
fprintf('Difference from A\\b: %.2e\n', norm(x - A \ b));
