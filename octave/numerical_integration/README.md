# Numerical integration in Octave/MATLAB

Quadrature rules written from scratch, each in a single-interval and a
composite version, plus an interactive program that lets you type a function
and choose a method. Everything runs in both GNU Octave and MATLAB.

## Methods

| Rule | Single interval | Composite | Points used | Exact for polynomials up to degree |
|---|---|---|---|---|
| Midpoint | `midpoint.m` | `comp_midpoint.m` | midpoint | 1 |
| Trapezoid | `trap.m` | `comp_trap.m` | endpoints | 1 |
| Simpson 1/3 | `simp_onethird.m` | `comp_simp_onethird.m` (n even) | a, midpoint, b | 3 |
| Simpson 3/8 | `simp_threeeighth.m` | `comp_simp_threeeighth.m` (n multiple of 3) | 4 equally spaced | 3 |

Each function has a matching `example_*.m` script.
All functions take a function handle, e.g. `f = @(x) exp(-x.^2)`.

## Interactive program

`numerical_integrator.m` asks for f(x), the limits, and a method (1-8),
asks for n if the method is composite, and prints the estimate together with
a reference value from `quadgk` and the absolute error.

## How to run

Run scripts from inside this folder, so Octave finds the functions:

    cd octave/numerical_integration
    octave-cli example_comp_simp_onethird.m
    octave-cli numerical_integrator.m

## Test problem

I = integral of exp(-x^2) from 1 to 3. Exact value 0.139385
(= sqrt(pi)/2 * (erf(3) - erf(1))).

Single-interval results:

| Rule | Estimate | Abs. error |
|---|---|---|
| Midpoint | 0.0366 | 0.103 |
| Trapezoid | 0.3680 | 0.229 |
| Simpson 1/3 | 0.1715 | 0.032 |
| Simpson 3/8 | 0.1419 | 0.0025 |

The function is convex and decreasing steeply on [1, 3], so the midpoint rule
underestimates and the trapezoid rule overestimates. The exact value lies
between them. Simpson combines the two and is much closer.

Composite results (n = 12):

    PASTE OUTPUT OF THE example_comp_*.m SCRIPTS HERE

## Checks

- Simpson rules reproduce x^3 exactly (e.g. x^3 on [0, 2] gives 4);
  midpoint gives 2 and trapezoid gives 8.
- Composite rules approach the `quadgk` reference as n grows.

## Expected behaviour (theory)

| Rule | Composite error order |
|---|---|
| Midpoint | O(h^2) |
| Trapezoid | O(h^2) |
| Simpson 1/3 and 3/8 | O(h^4) |

A convergence study (error against h on a log-log plot) is the next step, to
confirm these orders numerically. This README will be updated with the plot.

## Known limits

- Rules that evaluate endpoints (trapezoid, Simpson) fail on functions
  undefined there, such as sin(x)/x at 0. The midpoint rule still works.
- Loops are used for clarity, not speed.
- `numerical_integrator.m` waits for keyboard input, so it cannot run in
  GitHub Actions.
