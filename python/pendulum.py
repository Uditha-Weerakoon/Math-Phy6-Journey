import numpy as np
import matplotlib.pyplot as plt

# Simple pendulum: small-angle solution vs time
g, L = 9.81, 1.0
theta0 = 0.1  # initial angle in radians
omega = np.sqrt(g / L)

t = np.linspace(0, 10, 500)
theta = theta0 * np.cos(omega * t)

plt.plot(t, theta)
plt.xlabel("time (s)")
plt.ylabel("angle (rad)")
plt.title("Small-angle pendulum")
plt.title("Small-angle pendulum")
plt.savefig("python/pendulum.png", dpi=150)
plt.show()