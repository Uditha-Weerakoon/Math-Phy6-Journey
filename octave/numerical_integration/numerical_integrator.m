% NUMERICAL_INTEGRATOR  Interactive numerical integration.
% Asks for a function, limits and a method, then prints the result.
% Methods: midpoint, trapezoid, Simpson 1/3, Simpson 3/8
% (each as a single interval and as a composite rule).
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
fprintf('  5) Simpson 1/3 (single interval)\n');
fprintf('  6) Composite Simpson 1/3   (n must be even)\n');
fprintf('  7) Simpson 3/8 (single interval)\n');
fprintf('  8) Composite Simpson 3/8   (n must be a multiple of 3)\n');
choice = input('Choose a method (1-8): ');

if ~any(choice == 1:8)
    error('Choice must be a number from 1 to 8.');
end

% Ask for n only for the composite methods (2, 4, 6, 8)
if any(choice == [2 4 6 8])
    n = input('Number of subintervals n: ');
    if n < 1 || n ~= round(n)
        error('n must be a positive integer.');
    end
    if choice == 6 && mod(n, 2) ~= 0
        error('Composite Simpson 1/3 needs an even n.');
    end
    if choice == 8 && mod(n, 3) ~= 0
        error('Composite Simpson 3/8 needs n to be a multiple of 3.');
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
    case 5
        name = 'Simpson 1/3';
        I = simp_onethird(f, a, b);
    case 6
        name = sprintf('Composite Simpson 1/3 (n = %d)', n);
        I = comp_simp_onethird(f, a, b, n);
    case 7
        name = 'Simpson 3/8';
        I = simp_threeeighth(f, a, b);
    case 8
        name = sprintf('Composite Simpson 3/8 (n = %d)', n);
        I = comp_simp_threeeighth(f, a, b, n);
end

fprintf('\nMethod: %s\n', name);
fprintf('Integral estimate: %.10f\n', I);

% Reference value from Octave's adaptive integrator
% (arrayfun lets it work even if you typed x^2 instead of x.^2)
try
    Iref = quadgk(@(x) arrayfun(f, x), a, b);
    fprintf('Reference (quadgk): %.10f\n', Iref);
    fprintf('Absolute error:     %.2e\n', abs(I - Iref));
catch
    fprintf('(Reference value could not be computed.)\n');
end
