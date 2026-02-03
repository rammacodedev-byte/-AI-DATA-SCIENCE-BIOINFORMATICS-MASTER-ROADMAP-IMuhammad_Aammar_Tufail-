# install_spades.ps1
# Automates the installation of SPAdes using Conda
# Based on user instructions in Main.txt

Write-Host ">>> Starting SPAdes Installation" -ForegroundColor Cyan

# Ensure Conda is available
if (-not (Get-Command conda -ErrorAction SilentlyContinue)) {
    Write-Error "Conda not found. Please install Miniconda or Anaconda first."
    exit 1
}

# 1. Remove existing environment if it exists
Write-Host "Removing existing 'spades_env' (if any)..." -ForegroundColor Gray
conda env remove -n spades_env -y

# 2. Create new environment
Write-Host "Creating new environment 'spades_env'..." -ForegroundColor Cyan
conda create -n spades_env python=3.9 -y

# Note: In a script, 'conda activate' might not work directly depending on shell setup.
# We will use 'conda run' for the installation or instructing user to activate.
# Installing directly into the env using -n

# 3. Install SPAdes
Write-Host "Installing SPAdes..." -ForegroundColor Cyan
conda install -n spades_env -c bioconda -c conda-forge spades -y

# 4. Verify
Write-Host "Verifying Installation..." -ForegroundColor Cyan
conda run -n spades_env spades.py --version

Write-Host "`n>>> Installation Complete!" -ForegroundColor Green
Write-Host "To use SPAdes, run: conda activate spades_env" -ForegroundColor Yellow
