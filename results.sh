#!/bin/bash

OUT="c2h6.out"
RESULT="h2o_results.txt"

echo "===== TOTAL ENERGY =====" > "$RESULT"
grep "FINAL SINGLE POINT ENERGY" "$OUT" | tail -1 >> "$RESULT"

echo "===== NUMBER OF BASIS FUNCTIONS =====" >> "$RESULT"
grep "basis functions" "$OUT" | tail -1 >> "$RESULT"

echo "===== ORBITAL ENERGIES =====" >> "$RESULT"
grep -A 30 "ORBITAL ENERGIES" "$OUT" | head -31 >> "$RESULT"

echo "===== DIPOLE MOMENT =====" >> "$RESULT"
grep -i -A 8 "DIPOLE MOMENT" "$OUT" >> "$RESULT"

echo "===== MULLIKEN CHARGES =====" >> "$RESULT"
grep -A 15 "MULLIKEN ATOMIC CHARGES" "$OUT" >> "$RESULT"

echo "===== VIBRATIONAL FREQUENCIES =====" >> "$RESULT"
grep -A 30 "VIBRATIONAL FREQUENCIES" "$OUT" >> "$RESULT"

echo "===== COMPUTATIONAL TIME =====" >> "$RESULT"
grep "TOTAL RUN TIME" "$OUT" >> "$RESULT"

echo "Results saved in $RESULT"

