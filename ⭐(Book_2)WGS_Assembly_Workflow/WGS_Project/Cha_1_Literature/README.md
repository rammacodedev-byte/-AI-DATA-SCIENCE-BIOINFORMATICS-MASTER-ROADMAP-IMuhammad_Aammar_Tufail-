# ============================================================
# Whole Genome Sequencing and Assembly
# ============================================================

# Overview:
# This workflow outlines how to download raw sequencing reads using grabseqs 
# for Illumina, Nanopore, and PacBio datasets.

# ============================================================
# 1. Raw Reads Download
# ============================================================

# We will use grabseqs to download raw sequencing data.

# ------------------------------------------------------------
# 1.1 Install grabseqs
# ------------------------------------------------------------

# Create conda environment
conda create -n grabseqs -y
conda activate grabseqs

# Install Python 3.9
conda install python=3.9 -y

# Install grabseqs
pip install grabseqs

# Install dependencies
conda install -c conda-forge pigz -y
conda install -c bioconda sra-tools -y

# Verify installation
grabseqs --help

# Notes:
# - pigz is required for parallel compression/decompression
# - sra-tools is required to download data from NCBI SRA

# ------------------------------------------------------------
# 1.2 Download Raw Reads
# ------------------------------------------------------------

# Activate environment
conda activate grabseqs

# Illumina Short Reads
grabseqs sra -t 4 -m metadata.csv -o ./01_raw_reads/short_reads -r 4 SRR8893090

# Nanopore Long Reads (First Run)
grabseqs sra -t 4 -m metadata.csv -o ./01_raw_reads/long_reads -r 4 SRR8893087

# Nanopore Long Reads (Second Run)
grabseqs sra -t 4 -m metadata.csv -o ./01_raw_reads/long_reads -r 4 SRR8893086

# PacBio Long Reads
grabseqs sra -t 4 -m metadata.csv -o ./01_raw_reads/long_reads -r 4 SRR8893091

# Notes:
# - -t 4 specifies 4 threads for parallel download
# - -m metadata.csv points to your metadata file with run information
# - -o specifies the output directory
# - -r 4 retries downloads up to 4 times on failure

# ============================================================
# Summary:
# ============================================================
# 1. Install grabseqs in a dedicated conda environment
# 2. Ensure dependencies (pigz, sra-tools) are installed
# 3. Download Illumina, Nanopore, and PacBio reads into organized folders
# 4. Use metadata files for batch downloading
