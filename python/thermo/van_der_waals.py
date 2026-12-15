"""Van der Waals gas: critical point and isotherms (CO2).

1. Derive the critical point symbolically with SymPy.
2. Compare with the measured critical constants of CO2.
3. Plot van der Waals isotherms against the ideal gas.
"""
from pathlib import Path

import numpy as np
import matplotlib.pyplot as plt
import sympy as sp

# ---------- 1. Symbolic critical point ----------
V, T = sp.symbols("V T", positive=True)
a_s, b_s, R_s = sp.symbols("a b R", positive=True)

P_expr = R_s * T / (V - b_s) - a_s / V**2
dP = sp.diff(P_expr, V)
d2P = sp.diff(P_expr, V, 2)

sol = sp.solve([dP, d2P], [V, T], dict=True)[0]
Vc_s = sp.simplify(sol[V])
Tc_s = sp.simplify(sol[T])
Pc_s = sp.simplify(P_expr.subs({V: Vc_s, T: Tc_s}))

print("Symbolic critical point:")
print("  Vc =", Vc_s)
print("  Tc =", Tc_s)
print("  Pc =", Pc_s)

# ---------- 2. Numbers for CO2 ----------
R = 8.314        # J/(mol K)
a = 0.364        # Pa m^6/mol^2
b = 4.267e-5     # m^3/mol

values = {R_s: R, a_s: a, b_s: b}
Vc = float(Vc_s.subs(values))
Tc = float(Tc_s.subs(values))
Pc = float(Pc_s.subs(values))

print(f"\nCO2 (van der Waals): Tc = {Tc:.1f} K, Pc = {Pc/1e6:.2f} MPa, "
      f"Vc = {Vc*1e6:.1f} cm^3/mol")
print("CO2 (measured):      Tc = 304.1 K, Pc = 7.38 MPa")
print(f"Critical compressibility Pc*Vc/(R*Tc) = {Pc*Vc/(R*Tc):.3f} "
      "(theory 3/8 = 0.375, CO2 measured about 0.27)")


# ---------- 3. Isotherms ----------
def p_vdw(V, T):
    return R * T / (V - b) - a / V**2


def p_ideal(V, T):
    return R * T / V


Vs = np.linspace(0.6e-4, 5e-4, 800)   # m^3/mol, all above b

fig, ax = plt.subplots(figsize=(7, 5))
for factor in (0.85, 0.95, 1.0, 1.1):
    ax.plot(Vs * 1e6, p_vdw(Vs, factor * Tc) / 1e6,
            label=f"vdW, T = {factor:.2f} Tc")
ax.plot(Vs * 1e6, p_ideal(Vs, Tc) / 1e6, "k--", label="ideal gas, T = Tc")
ax.plot(Vc * 1e6, Pc / 1e6, "ko", label="critical point")

ax.set_xlabel("molar volume (cm$^3$/mol)")
ax.set_ylabel("pressure (MPa)")
ax.set_ylim(-5, 15)
ax.set_title("Van der Waals isotherms for CO$_2$")
ax.legend()
ax.grid(alpha=0.3)

out = Path(__file__).parent / "van_der_waals.png"
fig.savefig(out, dpi=150)
print(f"\nSaved {out}")
