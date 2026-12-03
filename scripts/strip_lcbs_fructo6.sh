#!/bin/sh

#SBATCH -A naiss2026-4-1938-cpu
#SBATCH -p cpu
#SBATCH -J strip_lcbs_fructo6
#SBATCH -t 00:10:00
#SBATCH -c 1
#SBATCH -e strip_lcbs_fructo6.err
#SBATCH -o strip_lcbs_fructo6.out

PROJ=/nobackup/proj/disk/naiss2026-4-1938
APPS=$PROJ/apps
OUT=$PROJ/shared/Bee/results/progressivemauve

apptainer exec -B $PROJ $APPS/progressivemauve.sif \
stripSubsetLCBs $OUT/fructo6.xmfa $OUT/fructo6.xmfa.bbcols $OUT/fructo6_core.xmfa 500 6
