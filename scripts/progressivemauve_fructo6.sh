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
DATA=$PROJ/shared/Bee/files/raw_data/ncbi_dataset/data_fructo/reversed
OUT=$PROJ/shared/Bee/results/progressivemauve

apptainer exec -B $PROJ $APPS/progressivemauve.sif \
progressiveMauve --output=$OUT/fructo6.xmfa \
$DATA/reverse_GCF_024029775.1_ASM2402977v1_genomic.fna \
$DATA/reverse_GCF_058511985.1_ASM5851198v1_genomic.fna \
$DATA/GCF_058511285.1_ASM5851128v1_genomic.fna \
$DATA/reverse_GCF_058510575.1_ASM5851057v1_genomic.fna \
$DATA/reverse_GCF_058509935.1_ASM5850993v1_genomic.fna \
$DATA/GCF_058508565.1_ASM5850856v1_genomic.fna
