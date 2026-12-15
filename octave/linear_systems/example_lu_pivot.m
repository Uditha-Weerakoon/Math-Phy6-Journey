% Example: LU with partial pivoting
clear; close all; clc;

tests = {[0, 1; 1, 1], ...
         [3, -0.1, -0.2; 0.1, 7, -0.3; 0.3, -0.2, 10], ...
         [1, 2, 3; 4, 5, 6; 7, 8, 10], ...
         rand(5)};

for t = 1:length(tests)
    A = tests{t};
    [L, U, P] = lu_pivot(A);
    [L2, U2, P2] = lu(A);
    fprintf('Test %d: |P*A - L*U| = %.2e,  diff from built-in lu = %.2e\n', ...
            t, norm(P * A - L * U), norm(L - L2) + norm(U - U2) + norm(P - P2));
end

% Solve A*x = b with your own pieces
A = [1, 2, 3; 4, 5, 6; 7, 8, 10];
b = [1; 2; 3];
[L, U, P] = lu_pivot(A);
x = back_sub(U, forward_sub(L, P * b));
fprintf('Solve check |A*x - b| = %.2e\n', norm(A * x - b));
