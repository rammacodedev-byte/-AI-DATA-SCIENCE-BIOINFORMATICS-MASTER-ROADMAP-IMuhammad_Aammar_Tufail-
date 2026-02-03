#!/usr/bin/env bash

############################################
# installation.sh
# Short-read QC & Reporting Environment Setup
# Compatible with Windows (Git Bash / WSL)
############################################

# ------------------------------------------
# Initialize Conda for non-interactive shells
# ------------------------------------------
eval "$(conda shell.bash hook)"

# ------------------------------------------
# Global Conda Configuration (BEST PRACTICE)
# ------------------------------------------
conda config --add channels conda-forge
conda config --add channels bioconda
conda config --set channel_priority strict

# ------------------------------------------
# 01. FastQC & Fastp Environment
# ------------------------------------------

ENV_QC="01_short_read_qc"

# Create environment if it does not exist
conda create -n $ENV_QC -y python=3.10

# Activate environment
conda activate $ENV_QC

# Install QC tools
conda install -y fastqc fastp

# Verify installation
fastqc --version
fastp --version


# ------------------------------------------
# 02. MultiQC Environment
# ------------------------------------------

ENV_MQC="02_multiqc"

# Create environment
conda create -n $ENV_MQC -y python=3.10

# Activate environment
conda activate $ENV_MQC

# Install MultiQC (conda-forge REQUIRED)
conda install -y multiqc

# Verify installation
multiqc --version


echo "✅ All environments installed successfully!"

############################################
# installation.ps1
# Windows-safe Bioinformatics QC Setup
############################################

conda --version

conda config --add channels conda-forge
conda config --add channels bioconda
conda config --set channel_priority strict

# ------------------------------------------
# FastQC Environment (Windows-compatible)
# ------------------------------------------

$ENV_QC = "01_short_read_qc"

conda create -n $ENV_QC -y python=3.10
conda install -n $ENV_QC -y -c bioconda fastqc

conda run -n $ENV_QC fastqc --version

Write-Host "⚠ fastp skipped (not supported on native Windows)"

# ------------------------------------------
# MultiQC Environment
# ------------------------------------------

$ENV_MQC = "02_multiqc"

conda create -n $ENV_MQC -y python=3.10
conda install -n $ENV_MQC -y -c conda-forge -c bioconda multiqc

conda run -n $ENV_MQC multiqc --version

Write-Host "✅ Windows environments installed successfully!"
