# run_qc.ps1
# WGS Pipeline - Step 1: Quality Control

param (
    [string]$InputReadDir = "..\..\Cha_2_Data_Preprocessing\00_raw_reads\short_reads",
    [string]$OutputDir = "..\results"
)

# Import Utils
. "$PSScriptRoot\utils.ps1"

try {
    Setup-Logging "run_qc"
    Log-Message "Starting Quality Control Pipeline" "INFO"
    
    # Setup Directories
    $InputReadDir = Resolve-Path $InputReadDir
    $QCDir = Join-Path $OutputDir "fastqc_reports"
    if (-not (Test-Path $QCDir)) { New-Item -ItemType Directory -Path $QCDir | Out-Null }
    
    # Check Tool
    if (-not (Check-Tool "FastQC" "fastqc")) {
        throw "FastQC is not installed or not in PATH."
    }
    
    # Find Files
    $readFiles = Get-ChildItem -Path $InputReadDir -Filter "*.fastq.gz"
    if ($readFiles.Count -eq 0) {
        throw "No .fastq.gz files found in $InputReadDir"
    }
    
    Log-Message "Found $($readFiles.Count) files. Running FastQC..." "INFO"
    
    foreach ($file in $readFiles) {
        Log-Message "Processing: $($file.Name)" "INFO"
        fastqc --outdir $QCDir $file.FullName
        if ($LASTEXITCODE -ne 0) {
            Log-Message "FastQC failed for $($file.Name)" "ERROR"
        }
    }
    
    Log-Message "QC Pipeline completed successfully. Reports: $QCDir" "SUCCESS"
}
catch {
    Log-Message "Pipeline Failed: $_" "ERROR"
    exit 1
}
