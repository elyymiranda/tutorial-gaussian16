#!/bin/bash
#SBATCH --job-name=naftaleno_opt
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=8GB
#SBATCH --time=24:00:00
#SBATCH --partition=normal        # [PREENCHER - nome da fila]
#SBATCH --output=naftaleno_opt.out
#SBATCH --error=naftaleno_opt.err

# Carregar o modulo do Gaussian
module load gaussian/16           # [PREENCHER - nome do modulo]

# Diretorio temporario para scratch
export GAUSS_SCRDIR=/tmp/$SLURM_JOB_ID
mkdir -p $GAUSS_SCRDIR

# Rodar o Gaussian
g16 < naftaleno_opt.com > naftaleno_opt.log

# Limpar scratch
rm -rf $GAUSS_SCRDIR
