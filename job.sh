#!/bin/bash
#SBATCH --time 1-00:00:00
#SBATCH --nodes 1
#SBATCH --partition allcpu
#SBATCH --job-name HGCALmetrics
#SBATCH --output /data/dust/user/mmozzani/CMSHGCaloChallenge/slurm/metrics-%j.out

source ~/.bashrc
cd /data/dust/user/mmozzani/CMSHGCaloChallenge/ || exit
source .venv/bin/activate

python hgcal_metrics.py -c config_HGCal_photons.json -g GENERATED_FILES.txt -p PLOT_DIR/ -d /data/dust/user/mmozzani/HGCAL_dataset/fixed_energy_dataset/singlePhoton_50/h5s/ --name CaloHadronicVAE --plot

dmesg | grep -i "killed process"

exit
