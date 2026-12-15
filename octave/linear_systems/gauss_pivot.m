function x = gauss_pivot(A, b, use_pivot)
% GAUSS_PIVOT  Solve A*x = b by Gaussian elimination.
%   x = GAUSS_PIVOT(A, b) uses partial pivoting.
%   x = GAUSS_PIVOT(A, b, false) turns pivoting off, to show why it matters.
%   A must be square, b a column vector.

if nargin < 3
    use_pivot = true;
end

[m, n] = size(A);
if m ~= n
    error('gauss_pivot: matrix A must be square.');
end

nb = n + 1;
Aug = [A, b(:)];

% forward elimination
for k = 1:n-1
    if use_pivot
        [~, p] = max(abs(Aug(k:n, k)));
        ipr = p + k - 1;
        if ipr ~= k
            Aug([k, ipr], :) = Aug([ipr, k], :);
        end
    end
    if abs(Aug(k, k)) < eps
        error('gauss_pivot: zero pivot at step %d (matrix may be singular).', k);
    end
    for i = k+1:n
        factor = Aug(i, k) / Aug(k, k);
        Aug(i, k:nb) = Aug(i, k:nb) - factor * Aug(k, k:nb);
    end
end

if abs(Aug(n, n)) < eps
    error('gauss_pivot: matrix is singular.');
end

% back substitution
x = zeros(n, 1);
x(n) = Aug(n, nb) / Aug(n, n);
for i = n-1:-1:1
    x(i) = (Aug(i, nb) - Aug(i, i+1:n) * x(i+1:n)) / Aug(i, i);
end
end
