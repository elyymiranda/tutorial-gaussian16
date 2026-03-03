#!/bin/bash
#PBS -N naftaleno_opt
#PBS -l nodes=1:ppn=8
#PBS -l mem=8gb
#PBS -l walltime=24:00:00
#PBS -q normal                    # [PREENCHER - nome da fila]
#PBS -o naftaleno_opt.out
#PBS -e naftaleno_opt.err

cd $PBS_O_WORKDIR

module load gaussian/16           # [PREENCHER - nome do modulo]

export GAUSS_SCRDIR=/scratch/$PBS_JOBID
mkdir -p $GAUSS_SCRDIR

g16 < naftaleno_opt.com > naftaleno_opt.log

rm -rf $GAUSS_SCRDIR
