# install_fastp.ps1
# Automates the installation of fastp using Conda

Write-Host ">>> Starting fastp Installation" -ForegroundColor Cyan

# Ensure Conda
if (-not (Get-Command conda -ErrorAction SilentlyContinue)) {
    Write-Error "Conda not found."
    exit 1
}

# Install into the existing QC environment or creating a new one
# We'll assume the user wants it in '01_short_read_qc' as per earlier docs
$EnvName = "01_short_read_qc"

Write-Host "Installing fastp into '$EnvName'..." -ForegroundColor Cyan
conda install -n $EnvName -c bioconda fastp -y

Write-Host "`n>>> fastp Installation Complete!" -ForegroundColor Green
Write-Host "Ensure you activate '$EnvName' before running the pipeline." -ForegroundColor Yellow
