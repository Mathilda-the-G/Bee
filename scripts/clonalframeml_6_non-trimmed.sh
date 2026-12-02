#!/bin/sh

#SBATCH -A naiss2026-4-1938-cpu
#SBATCH -p cpu
#SBATCH -J cframe_6_non-trimmed
#SBATCH -t 00:30:00
#SBATCH -c 1
#SBATCH -e cframe_6_non-trimmed.err
#SBATCH -o cframe_6_non-trimmed.out

PROJ=/nobackup/proj/disk/naiss2026-4-1938
APPS=$PROJ/apps
TREE=$PROJ/shared/Bee/results/iTOL/clonalframe_trees/non-trimmed_without_LMES_and_clade.nwk
ALN=$PROJ/shared/Bee/results/progressivemauve/fructo6_core.fasta

apptainer exec -B $PROJ $APPS/clonalframeml.sif \
ClonalFrameML $TREE $ALN non-trimmed_6
