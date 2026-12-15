% Example: LU decomposition without pivoting
clear; close all; clc;

A = [3, -0.1, -0.2; 0.1, 7, -0.3; 0.3, -0.2, 10];
[L, U] = lu_naive(A);
disp('L ='); disp(L);
disp('U ='); disp(U);
fprintf('Check |L*U - A|: %.2e\n\n', norm(L * U - A));

A1 = [10, 2, -1; -3, -6, 2; 1, 1, 5];
[L1, U1] = lu_naive(A1);
disp('L1 ='); disp(L1);
disp('U1 ='); disp(U1);
fprintf('Check |L1*U1 - A1|: %.2e\n\n', norm(L1 * U1 - A1));

% Solve A*x = b using your own LU and substitution routines
b = [7.85; -19.3; 71.4];
x = back_sub(U, forward_sub(L, b));
fprintf('Check |A*x - b|: %.2e\n', norm(A * x - b));

% Where it fails: a zero pivot
try
    lu_naive([0, 1; 1, 1]);
catch err
    fprintf('Expected failure: %s\n', err.message);
end
