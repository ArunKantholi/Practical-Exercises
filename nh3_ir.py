
import numpy as np
import matplotlib.pyplot as plt

# NH3 HF IR frequencies (cm-1)
frequency = np.array([
    1055.91,
    1558.05, 1558.20,
    3192.33,
    3321.32, 3321.44
])

# NH3 HF IR intensities (km/mol)
intensity = np.array([
    0.017174,
    0.001698, 0.001693,
    0.001095,
    0.000370, 0.000369
])

# Lorentzian broadening
width = 25  # FWHM in cm-1
x = np.linspace(500, 4000, 4000)
gamma = width / 2

spectrum = np.zeros_like(x)

for freq, inten in zip(frequency, intensity):
    spectrum += inten * gamma**2 / (
        (x - freq)**2 + gamma**2
    )

# Plot IR spectrum
plt.figure(figsize=(10, 5))
plt.plot(x, spectrum, linewidth=1.5)

plt.xlabel("Wavenumber (cm$^{-1}$)")
plt.ylabel("IR Intensity (km/mol)")
plt.title("NH3 - HF/cc-pVDZ IR Spectrum")

plt.xlim(500, 4000)
plt.gca().invert_xaxis()
plt.grid(alpha=0.3)

plt.tight_layout()

plt.savefig("NH3_HF_IR.png", dpi=300)

plt.close()

