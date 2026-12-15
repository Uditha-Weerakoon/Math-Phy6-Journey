"""Maxwell construction for the van der Waals gas (reduced variables).

Finds the saturation pressure p_sat(t) where the two lobes of the
vdW loop have equal area, then plots the isotherm and the coexistence curve.
"""
from pathlib import Path

import numpy as np
import matplotlib.pyplot as plt
from scipy.optimize import brentq


def p_red(v, t):
    """Reduced van der Waals pressure."""
    return 8 * t / (3 * v - 1) - 3 / v**2


def spinodal_pressures(t):
    """Pressures at the local minimum and maximum of the isotherm (t < 1)."""
    # dp/dv = 0  <=>  4 t v^3 - 9 v^2 + 6 v - 1 = 0
    r = np.roots([4 * t, -9, 6, -1])
    v = np.sort(r[np.abs(r.imag) < 1e-9].real)
    v = v[v > 1 / 3]
    return p_red(v[0], t), p_red(v[-1], t)


def volume_roots(p, t):
    """Smallest (liquid) and largest (gas) volume with p_vdw(v) = p."""
    # p (3v-1) v^2 = 8 t v^2 - 3 (3v-1)  ->  cubic in v
    r = np.roots([3 * p, -(p + 8 * t), 9, -3])
    r = np.sort(r[np.abs(r.imag) < 1e-9].real)
    return r[0], r[-1]


def area_difference(p, t):
    """Integral of (p_vdw - p) from v_l to v_g. Zero at p = p_sat."""
    vl, vg = volume_roots(p, t)
    return ((8 * t / 3) * np.log((3 * vg - 1) / (3 * vl - 1))
            + 3 * (1 / vg - 1 / vl) - p * (vg - vl))


def maxwell(t):
    """Return p_sat, v_liquid, v_gas at reduced temperature t < 1."""
    p_lo, p_hi = spinodal_pressures(t)
    span = p_hi - p_lo
    lo = max(p_lo + 1e-6 * span, 1e-6)
    hi = p_hi - 1e-6 * span
    p_sat = brentq(area_difference, lo, hi, args=(t,), xtol=1e-12)
    vl, vg = volume_roots(p_sat, t)
    return p_sat, vl, vg


# ---------- one isotherm in detail ----------
t0 = 0.85
p_sat, vl, vg = maxwell(t0)
print(f"t = {t0}: p_sat = {p_sat:.5f}, v_liquid = {vl:.4f}, v_gas = {vg:.4f}")
print(f"  area difference at p_sat: {area_difference(p_sat, t0):.2e}")

# ---------- coexistence curve ----------
ts = np.linspace(0.60, 0.999, 60)
psat, vliq, vgas = [], [], []
for t in ts:
    ps, a, b = maxwell(t)
    psat.append(ps); vliq.append(a); vgas.append(b)
psat, vliq, vgas = map(np.array, (psat, vliq, vgas))

# ---------- convert to CO2 ----------
R, a_co2, b_co2 = 8.314, 0.364, 4.267e-5
Tc = 8 * a_co2 / (27 * R * b_co2)
Pc = a_co2 / (27 * b_co2**2)
print(f"\nCO2 at T = {t0 * Tc:.1f} K: vdW saturation pressure = "
      f"{p_sat * Pc / 1e6:.2f} MPa")

# ---------- plots ----------
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(12, 5))

v = np.linspace(0.45, 6, 1500)
ax1.plot(v, p_red(v, t0), label=f"vdW isotherm, t = {t0}")
ax1.hlines(p_sat, vl, vg, colors="k", linestyles="--", label="Maxwell line")
m = (v >= vl) & (v <= vg)
ax1.fill_between(v[m], p_red(v[m], t0), p_sat,
                 where=p_red(v[m], t0) >= p_sat, alpha=0.3, color="tab:green")
ax1.fill_between(v[m], p_red(v[m], t0), p_sat,
                 where=p_red(v[m], t0) <= p_sat, alpha=0.3, color="tab:red")
ax1.plot(vliq, psat, "k-", lw=1)
ax1.plot(vgas, psat, "k-", lw=1, label="coexistence curve")
ax1.set_xlim(0.4, 6); ax1.set_ylim(0, 1.3)
ax1.set_xlabel("reduced volume  v = V/Vc")
ax1.set_ylabel("reduced pressure  p = P/Pc")
ax1.set_title("Equal-area (Maxwell) construction")
ax1.legend(); ax1.grid(alpha=0.3)

ax2.plot(ts, psat)
ax2.plot(1, 1, "ko", label="critical point")
ax2.set_xlabel("reduced temperature  t = T/Tc")
ax2.set_ylabel("saturation pressure  p_sat / Pc")
ax2.set_title("Vapour-pressure curve (van der Waals)")
ax2.legend(); ax2.grid(alpha=0.3)

fig.tight_layout()
out = Path(__file__).parent / "maxwell_construction.png"
fig.savefig(out, dpi=150)
print(f"Saved {out}")
