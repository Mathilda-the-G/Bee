#!/bin/sh

#SBATCH -A naiss2026-4-1938-cpu
#SBATCH -p cpu
#SBATCH -J clonalframe2_fructo6
#SBATCH -t 12:00:00
#SBATCH -c 8
#SBATCH -e clonalframe2_fructo6.err
#SBATCH -o clonalframe2_fructo6.out

# ClonalFrame2 on the core alignment of the 6 main-species Fructobacillus genomes.
# Two chains with different seeds to check convergence.
# Core alignment = blocks in all 6 genomes from progressiveMauve, made with xmfa_to_fasta.py:
#   python3 scripts/xmfa_to_fasta.py results/progressivemauve/fructo6.xmfa results/progressivemauve/fructo6_core.fasta

PROJ=/nobackup/proj/disk/naiss2026-4-1938
APPS=$PROJ/apps
REPO=$PROJ/shared/Bee
ALN=$REPO/results/progressivemauve/fructo6_core.fasta
OUT=$REPO/results/clonalframe2

mkdir -p $OUT

$APPS/ClonalFrame2/ClonalFrame2 -i $ALN -o $OUT/fructo6_cf2_chain1.json -x 1000000 -s 1 -c 4 &
$APPS/ClonalFrame2/ClonalFrame2 -i $ALN -o $OUT/fructo6_cf2_chain2.json -x 1000000 -s 2 -c 4 &
wait
