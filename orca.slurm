#!/bin/bash
#SBATCH --job-name=ORCA
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --time=05:00:00
#SBATCH --mem=4GB
#SBATCH --output=orca_%j.log
#SBATCH --error=orca_%j.err

# Input file
molec_input="c2h6.inp"
name="${molec_input%.inp}"

# ORCA installation
ORCA_DIR="/home/arun.kantholi/software/orca_6_1_1_linux_x86-64_shared_openmpi418_nodmrg"

export PATH="$ORCA_DIR:$PATH"
export LD_LIBRARY_PATH="$ORCA_DIR:${LD_LIBRARY_PATH:-}"

# Working directory
cwd="$SLURM_SUBMIT_DIR"

# Local scratch
scratch="/tmp/orca_$SLURM_JOB_ID"
mkdir -p "$scratch"

# Copy input files
cp "$cwd/$molec_input" "$scratch/"
cp "$cwd"/*.xyz "$scratch/" 2>/dev/null || true

cd "$scratch"

# Run ORCA
"$ORCA_DIR/orca" "$molec_input" > "$cwd/$name.out"

orca_status=$?

# Generate Molden file
if [ "$orca_status" -eq 0 ] && [ -f "$name.gbw" ]; then
    "$ORCA_DIR/orca_2mkl" "$name" -molden
    mv "$name.molden.input" "$name.molden" 2>/dev/null || true
fi

# Copy results
cp "$name.gbw" "$cwd/" 2>/dev/null || true
cp "$name.hess" "$cwd/" 2>/dev/null || true
cp "$name.molden" "$cwd/" 2>/dev/null || true
cp "$name.xyz" "$cwd/" 2>/dev/null || true
cp "$name.property.txt" "$cwd/" 2>/dev/null || true

# Cleanup
cd "$cwd"
rm -rf "$scratch"

echo "ORCA calculation finished. Exit code: $orca_status"
