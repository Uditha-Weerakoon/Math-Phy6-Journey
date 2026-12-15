function y = forward_sub(L, b)
% FORWARD_SUB  Solve L*y = b for lower triangular L.

n = length(b);
y = zeros(n, 1);
for i = 1:n
    y(i) = (b(i) - L(i, 1:i-1) * y(1:i-1)) / L(i, i);
end
end
