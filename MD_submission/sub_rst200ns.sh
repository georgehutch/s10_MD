#!/bin/bash
#SBATCH --job-name=Amber_cMD
#SBATCH --nodes=1
#SBATCH --cpus-per-gpu=1
#SBATCH --gpus-per-task=1
#SBATCH --partition=far-gpu,defq-gpu
#SBATCH --gpus=1
#SBATCH --gres=gpu:1
#SBATCH --distribution=cyclic
#SBATCH --time=30:00:00

module load amber/22
echo "--------- Starting ------------"
echo $(date)
#
# 2. Set directories

export MYDIR="$HOME/MD/RNA_binding/200ns/V1/MD"
export MYEXE="pmemd.cuda_SPFP"

cd $MYDIR
pwd

export PROTEIN="s10_peptide"
echo $PROTEIN
echo "Starting rst 200ns"
#read user1

x0=50

int=10
x=`expr $x0 + $int`
X=200
for x in `seq $x $int $X`; do
        pmemd.cuda_SPFP -O -i md.i -o md$x.log -p $PROTEIN.prmtop -c md$x0.rst -x md$x.nc -r md$x.rst
        x0=$x
done
