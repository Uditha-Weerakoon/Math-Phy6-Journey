function I = midpoint(f, a, b)
% MIDPOINT  Single-interval midpoint rule.
%   I = MIDPOINT(f, a, b) approximates the integral of f from a to b
%   using f evaluated at the midpoint of [a, b].

c = (a + b) / 2;
I = (b - a) * f(c);
end
