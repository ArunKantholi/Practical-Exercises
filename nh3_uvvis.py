
import numpy as np
import matplotlib.pyplot as plt

# Read ORCA TDDFT data
# Column 1: Energy (eV)
# Column 2: Wavelength (nm)
# Column 3: Oscillator strength

data = np.loadtxt("UV.dat")

energy = data[:, 0]
wavelength = data[:, 1]
oscillator = data[:, 2]

# Wavelength range
wl = np.linspace(50, 250, 5000)

# Convert wavelength to energy (eV)
E = 1239.841984 / wl

# Gaussian broadening
FWHM = 0.3  # eV
sigma = FWHM / 2.35482

# Calculate broadened spectrum
spectrum = np.zeros_like(E)

for Ei, f in zip(energy, oscillator):
    spectrum += f * np.exp(
        -(E - Ei)**2 / (2 * sigma**2)
    )

# Plot UV spectrum
plt.figure(figsize=(9, 5))

plt.plot(wl, spectrum, linewidth=2)
plt.fill_between(wl, spectrum, alpha=0.2)

plt.xlabel("Wavelength (nm)", fontsize=13)
plt.ylabel("Absorption Intensity (a.u.)", fontsize=13)

plt.title("NH3 UV-Vis Absorption Spectrum (HF/TDDFT)")

plt.xlim(50, 250)
plt.grid(alpha=0.3)

plt.tight_layout()

# Save high-resolution image
plt.savefig("NH3_UV_Vis.png", dpi=300)

plt.show()
