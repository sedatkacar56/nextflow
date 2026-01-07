#!/bin/bash
#SBATCH -A r00717
#SBATCH --job-name=NF_Dinesh_flex2_intense
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --mem=4G
#SBATCH --time=3-00:00:00
#SBATCH --mail-user=skacar@iu.edu
#SBATCH --mail-type=END,FAIL
#SBATCH --output=nextflow_master_intense.log

cd /N/scratch/skacar

# Load required modules
module load java/21.0.8

# Run Nextflow pipeline
nextflow run cellranger_pipeline_intense.nf \
    -c nextflow.config \
    -profile hpc32 \
    -resume \
    -with-report \
    -with-timeline \
    -with-trace
