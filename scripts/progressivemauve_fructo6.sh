#!/bin/sh

#SBATCH -A naiss2026-4-1938-cpu
#SBATCH -p cpu
#SBATCH -J prog_mauve_fructo6
#SBATCH -t 01:00:00
#SBATCH -c 1
#SBATCH -e prog_mauve_fructo6.err
#SBATCH -o prog_mauve_fructo6.out

PROJ=/nobackup/proj/disk/naiss2026-4-1938
APPS=$PROJ/apps
DATA=$PROJ/shared/Bee/results/dnaapler
OUT=$PROJ/shared/Bee/results/progressivemauve

apptainer exec -B $PROJ $APPS/progressivemauve.sif \
progressiveMauve --output=$OUT/fructo6.xmfa \
$DATA/GCF_024029775.1/GCF_024029775.1_reoriented.fasta \
$DATA/GCF_058511985.1/GCF_058511985.1_chromosome.fasta \
$DATA/GCF_058511285.1/GCF_058511285.1_chromosome.fasta \
$DATA/GCF_058510575.1/GCF_058510575.1_reoriented.fasta \
$DATA/GCF_058509935.1/GCF_058509935.1_reoriented.fasta \
$DATA/GCF_058508565.1/GCF_058508565.1_reoriented.fasta
