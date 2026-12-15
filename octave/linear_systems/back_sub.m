function x = back_sub(U, y)
% BACK_SUB  Solve U*x = y for upper triangular U.

n = length(y);
x = zeros(n, 1);
for i = n:-1:1
    x(i) = (y(i) - U(i, i+1:n) * x(i+1:n)) / U(i, i);
end
end
