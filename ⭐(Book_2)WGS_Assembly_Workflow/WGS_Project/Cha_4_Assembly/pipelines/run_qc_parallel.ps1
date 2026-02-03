# run_qc_parallel.ps1
# WGS Pipeline - Advanced Step: Parallel Quality Control
# REQUIRES: PowerShell 7+

param (
    [string]$InputReadDir = "..\..\Cha_2_Data_Preprocessing\00_raw_reads\short_reads",
    [string]$OutputDir = "..\results",
    [int]$Threads = 4
)

# Import Utils
. "$PSScriptRoot\utils.ps1"

try {
    Initialize-Logging "run_qc_parallel"
    Write-LogMessage "Starting PARALLEL Quality Control (Threads: $Threads)" "INFO"
    
    # Check PowerShell Version
    if ($PSVersionTable.PSVersion.Major -lt 7) {
        throw "This script requires PowerShell 7+ for parallel processing."
    }

    # Setup Directories
    $InputReadDir = Resolve-Path $InputReadDir
    $QCDir = Join-Path $OutputDir "fastqc_reports"
    if (-not (Test-Path $QCDir)) { New-Item -ItemType Directory -Path $QCDir | Out-Null }
    
    # Check Tool
    if (-not (Test-ToolAvailability "FastQC" "fastqc")) {
        throw "FastQC is not installed or not in PATH."
    }
    
    # Find Files
    $readFiles = Get-ChildItem -Path $InputReadDir -Filter "*.fastq.gz"
    if ($readFiles.Count -eq 0) {
        throw "No .fastq.gz files found in $InputReadDir"
    }
    
    Write-LogMessage "Found $($readFiles.Count) files. Launching parallel jobs..." "INFO"
    
    # Parallel Execution Loop
    $readFiles | ForEach-Object -Parallel {
        $file = $_
        $QCDir = $using:QCDir
        
        # Simple internal logging (cannot access main log function directly across runspaces easily without thread safety)
        Write-Host "  [Thread] Processing $($file.Name)" -ForegroundColor Cyan
        
        fastqc --outdir $QCDir $file.FullName
        
        if ($LASTEXITCODE -ne 0) {
            Write-Host "  [Thread] Failed: $($file.Name)" -ForegroundColor Red
        }
        else {
            Write-Host "  [Thread] Done: $($file.Name)" -ForegroundColor Green
        }
    } -ThrottleLimit $Threads
    
    Write-LogMessage "Parallel QC Pipeline completed successfully. Reports: $QCDir" "SUCCESS"
}
catch {
    Write-LogMessage "Pipeline Failed: $_" "ERROR"
    exit 1
}
