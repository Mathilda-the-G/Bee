#!/bin/sh

#SBATCH -A naiss2026-4-1938-cpu
#SBATCH -p cpu
#SBATCH -J prog_mauve
#SBATCH -t 00:10:00
#SBATCH -c 1
#SBATCH -e prog_mauve.err
#SBATCH -o prog_mauve.out

PROJ=/nobackup/proj/disk/naiss2026-4-1938
APPS=$PROJ/apps
DATA=$PROJ/shared/Bee/files/raw_data/ncbi_dataset/data_fructo/reversed

apptainer exec -B $PROJ $APPS/progressivemauve.sif \
progressiveMauve --output=fructo.xmfa $DATA/*.fna

