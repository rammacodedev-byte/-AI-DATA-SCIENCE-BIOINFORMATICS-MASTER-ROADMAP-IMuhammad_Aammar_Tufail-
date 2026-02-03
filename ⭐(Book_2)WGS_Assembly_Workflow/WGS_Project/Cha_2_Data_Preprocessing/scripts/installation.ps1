############################################
# installation.ps1
# Short-read QC & Reporting Environment Setup
# Native PowerShell (Windows)
############################################

# Ensure conda is available
conda --version

# ------------------------------------------
# Global Conda Configuration (BEST PRACTICE)
# ------------------------------------------
conda config --add channels conda-forge
conda config --add channels bioconda
conda config --set channel_priority strict

# ------------------------------------------
# 01. FastQC & Fastp Environment
# ------------------------------------------

$ENV_QC = "01_short_read_qc"

conda create -n $ENV_QC -y python=3.10
conda activate $ENV_QC

conda install -y fastqc fastp

fastqc --version
fastp --version

# ------------------------------------------
# 02. MultiQC Environment
# ------------------------------------------

$ENV_MQC = "02_multiqc"

conda create -n $ENV_MQC -y python=3.10
conda activate $ENV_MQC

conda install -y multiqc

multiqc --version

Write-Host "✅ All environments installed successfully!"
