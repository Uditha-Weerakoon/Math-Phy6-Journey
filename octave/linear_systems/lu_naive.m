function [L, U] = lu_naive(A)
% LU_NAIVE  LU decomposition without pivoting (Doolittle).
%   [L, U] = LU_NAIVE(A) returns a unit lower triangular L and an upper
%   triangular U such that A = L*U. A must be square, and no zero pivot
%   may appear (otherwise use pivoting, e.g. the built-in lu).

[m, n] = size(A);
if m ~= n
    error('lu_naive: matrix A must be square.');
end

L = eye(n);
U = A;

for k = 1:n-1
    if abs(U(k, k)) < eps
        error('lu_naive: zero pivot at step %d. Pivoting is needed.', k);
    end
    for i = k+1:n
        L(i, k) = U(i, k) / U(k, k);
        U(i, k) = 0;
        U(i, k+1:n) = U(i, k+1:n) - L(i, k) * U(k, k+1:n);
    end
end
end
