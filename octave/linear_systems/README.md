# Solving linear systems in Octave/MATLAB

Direct methods for solving A x = b, written from scratch and checked
against the built-in `lu` and `\`. Everything runs in both GNU Octave and MATLAB.

## Files

| File | What it does |
|---|---|
| `forward_sub.m` | Solves L y = b for lower triangular L |
| `back_sub.m` | Solves U x = y for upper triangular U |
| `lu_naive.m` | LU decomposition without pivoting (Doolittle), A = L U |
| `lu_pivot.m` | LU decomposition with partial pivoting, P A = L U |
| `gauss_pivot.m` | Gaussian elimination on [A b], pivoting can be switched off |
| `example_lu.m` | Solves a 3x3 system with the built-in `lu` plus my substitutions |
| `example_lu_naive.m` | Tests `lu_naive`, including the zero-pivot failure |
| `example_lu_pivot.m` | Compares `lu_pivot` with the built-in `lu` on several matrices |
| `example_gauss_pivot.m` | Tests `gauss_pivot` on a classic textbook system |
| `example_tiny_pivot.m` | Experiment: what goes wrong without pivoting |

## How to run

Run each example from inside this folder, so Octave finds the functions:

    cd octave/linear_systems
    octave-cli example_lu_pivot.m

## Method in brief

1. Factorise: A = L U (or P A = L U with row swaps).
2. Forward substitution: solve L y = P b.
3. Back substitution: solve U x = y.

Factorising once and reusing L and U is cheaper than repeating elimination
when the same A is solved for many right-hand sides b.

## Experiment: why pivoting matters

System with a tiny pivot:

    [1e-17  1] [x1]   [1]
    [1      1] [x2] = [2]

The exact solution is very close to x = [1; 1].

Without pivoting, the multiplier is 1/1e-17 = 1e17. Rounding then wipes out
the "1" in row 2 (1 - 1e17 is stored as -1e17), and back substitution
returns a wrong x1. With partial pivoting the rows are swapped first, the
multiplier is 1e-17, and nothing is lost.

Output of `example_tiny_pivot.m`:

    PASTE YOUR OUTPUT HERE

Lesson: a small pivot does not make the matrix singular, but it can make the
elimination numerically unstable. Partial pivoting (choosing the largest
entry in the column as the pivot) avoids this at almost no extra cost.

## Checks used throughout

- `norm(P*A - L*U)` should be around 1e-15 (the factorisation is correct)
- `norm(A*x - b)` should be small (the solution satisfies the system)
- agreement with the built-in `lu` and `A\b`

## Known limits

- `lu_naive` stops with an error on a zero pivot; use `lu_pivot` instead.
- Only square matrices are handled; no check for ill-conditioning (see `cond(A)`).
- Loops are used for clarity, not speed. The built-ins are much faster.
