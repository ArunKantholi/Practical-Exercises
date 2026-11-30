#!/bin/bash

INPUT="${1:-nh3.out}"

# Extract all three columns
awk '
/ABSORPTION SPECTRUM VIA TRANSITION ELECTRIC DIPOLE MOMENTS/ {
    flag=1
    next
}
/ABSORPTION SPECTRUM VIA TRANSITION VELOCITY DIPOLE MOMENTS/ {
    flag=0
}
flag && $2=="->" {
    print $4, $6, $7
}
' "$INPUT" > UV.dat

# Generate separate column files
awk '{print $1}' UV.dat > Energy.dat

awk '{print $2}' UV.dat > Wavelength.dat

awk '{print $3}' UV.dat > Oscillator_strength.dat

echo "=================================="
echo "UV-Vis extraction completed!"
echo "=================================="

echo "Generated files:"
ls -lh UV.dat Energy.dat Wavelength.dat Oscillator_strength.dat

