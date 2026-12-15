function [L, U, P] = lu_pivot(A)
% LU_PIVOT  LU decomposition with partial pivoting, P*A = L*U.

[m, n] = size(A);
if m ~= n
    error('lu_pivot: matrix A must be square.');
end

L = eye(n);
U = A;
P = eye(n);

for k = 1:n-1
    % 1. find the row p >= k with the largest abs(U(p,k))
    [~, idx] = max(abs(U(k:n, k)));
    p = idx + k - 1;

    % 2. swap rows k and p in U and P, and columns 1:k-1 of L
    if p ~= k
        U([k, p], :)     = U([p, k], :);
        P([k, p], :)     = P([p, k], :);
        L([k, p], 1:k-1) = L([p, k], 1:k-1);
    end

    % 3. zero pivot check
    if abs(U(k, k)) < eps
        error('lu_pivot: matrix is singular.');
    end

    % 4. eliminate below the pivot
    for i = k+1:n
        L(i, k) = U(i, k) / U(k, k);
        U(i, k) = 0;
        U(i, k+1:n) = U(i, k+1:n) - L(i, k) * U(k, k+1:n);
    end
end
end
