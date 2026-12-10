% NUMERICAL_INTEGRATOR  Interactive numerical integration.
% Asks for a function, limits and a method, then prints the result.
% Methods: midpoint, composite midpoint, trapezoid, composite trapezoid.
clear; close all; clc;

fprintf('=== Numerical integration ===\n');
expr = input('Enter f(x), e.g. exp(-x.^2) or sin(x): ', 's');
f = str2func(['@(x) ' expr]);

% Test the function before using it
try
    f(1);
catch err
    error('Could not evaluate f(x): %s', err.message);
end

a = input('Lower limit a: ');
b = input('Upper limit b: ');

fprintf('\nMethods:\n');
fprintf('  1) Midpoint (single interval)\n');
fprintf('  2) Composite midpoint\n');
fprintf('  3) Trapezoid (single interval)\n');
fprintf('  4) Composite trapezoid\n');
choice = input('Choose a method (1-4): ');

% Ask for n only for the composite methods
if choice == 2 || choice == 4
    n = input('Number of subintervals n: ');
    if n < 1 || n ~= round(n)
        error('n must be a positive integer.');
    end
end

switch choice
    case 1
        name = 'Midpoint';
        I = midpoint(f, a, b);
    case 2
        name = sprintf('Composite midpoint (n = %d)', n);
        I = comp_midpoint(f, a, b, n);
    case 3
        name = 'Trapezoid';
        I = trap(f, a, b);
    case 4
        name = sprintf('Composite trapezoid (n = %d)', n);
        I = comp_trap(f, a, b, n);
    otherwise
        error('Choice must be 1, 2, 3 or 4.');
end

fprintf('\nMethod: %s\n', name);
fprintf('Integral estimate: %.10f\n', I);

% Reference value from Octave's adaptive integrator
try
    Iref = quadgk(f, a, b);
    fprintf('Reference (quadgk): %.10f\n', Iref);
    fprintf('Absolute error:     %.2e\n', abs(I - Iref));
catch
    fprintf('(Reference value could not be computed.)\n');
end
