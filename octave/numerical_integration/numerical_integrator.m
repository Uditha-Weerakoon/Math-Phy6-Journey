% NUMERICAL_INTEGRATOR  Interactive midpoint-rule integration.
% Asks for a function, limits and a method, then prints the result.
clear; close all; clc;

fprintf('=== Numerical integration ===\n');
expr = input('Enter f(x), e.g. exp(-x^2) or sin(x): ', 's');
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
fprintf('  2) Composite midpoint (n subintervals)\n');
choice = input('Choose a method (1-2): ');

switch choice
    case 1
        name = 'Midpoint';
        I = midpoint(f, a, b);
    case 2
        name = 'Composite midpoint';
        n = input('Number of subintervals n: ');
        I = comp_midpoint(f, a, b, n);
        name = sprintf('%s (n = %d)', name, n);
    otherwise
        error('Choice must be 1 or 2.');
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
