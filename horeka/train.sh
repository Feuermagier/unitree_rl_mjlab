#!/bin/bash

#SBATCH --ntasks=1
#SBATCH --cpus-per-task=38
#SBATCH --time="2880" # 48 hours
#SBATCH --partition="accelerated"
#SBATCH --constraint="LSDF"
#SBATCH --gres=gpu:1

source ~/.bashrc

echo ${@:1}
cd ~/code/unitree_rl_mjlab

micromamba activate unitree_mjlab
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$CONDA_PREFIX/lib

python scripts/train.py ${1} --env.scene.num-envs=4096 --agent.logger="wandb" ${@:2}
