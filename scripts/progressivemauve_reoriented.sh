#!/bin/sh

#SBATCH -A naiss2026-4-1938-cpu
#SBATCH -p cpu
#SBATCH -J p_mauve_reor
#SBATCH -t 00:10:00
#SBATCH -c 1
#SBATCH -e p_mauve_reor.err
#SBATCH -o pp_mauve_reor.out

PROJ=/nobackup/proj/disk/naiss2026-4-1938
APPS=$PROJ/apps
DATA=$PROJ/shared/Bee/results/dnaapler

apptainer exec -B $PROJ $APPS/progressivemauve.sif \
progressiveMauve --output=fructo.xmfa \
$DATA/GCF_024029775.1/GCF_024029775.1_reoriented.fasta \
$DATA/GCF_058506745.1/GCF_058506745.1_reoriented.fasta \
$DATA/GCF_058507945.1/GCF_058507945.1_reoriented.fasta \
$DATA/GCF_058508565.1/GCF_058508565.1_reoriented.fasta \
$DATA/GCF_058509935.1/GCF_058509935.1_reoriented.fasta \
$DATA/GCF_058510575.1/GCF_058510575.1_reoriented.fasta \
$DATA/GCF_058511285.1/GCF_058511285.1_chromosome.fasta \
$DATA/GCF_058511985.1/GCF_058511985.1_chromosome.fasta
