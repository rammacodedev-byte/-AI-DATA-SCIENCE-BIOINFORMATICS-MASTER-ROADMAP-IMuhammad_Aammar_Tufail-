# workflow.ps1
# Master WGS Pipeline Orchestrator
# Automates QC, Assembly, and Analysis

# Import Utils for checking success/failure logic if needed
# But basically we just call the other scripts

$ErrorActionPreference = "Stop"

Write-Host ">>> Starting Full WGS Master Pipeline" -ForegroundColor Magenta

# 1. Run QC
Write-Host "`n>>> [Module 1] Quality Control" -ForegroundColor Cyan
.\run_qc.ps1
if ($LASTEXITCODE -ne 0) { Write-Error "QC Module Failed"; exit 1 }

# 1.5. Run Advanced Filtering (fastp)
Write-Host "`n>>> [Module 1.5] Advanced Filtering (fastp)" -ForegroundColor Cyan
if (Test-Path "run_filtering.ps1") {
    .\run_filtering.ps1
    if ($LASTEXITCODE -ne 0) { Write-Warning "Filtering Module encountered issues (check logs)." }
}
else {
    Write-Warning "Skipping Filtering: run_filtering.ps1 not found."
}

# 2. Run Assembly
Write-Host "`n>>> [Module 2] Assembly (Metadata Driven)" -ForegroundColor Cyan
.\run_assembly.ps1
if ($LASTEXITCODE -ne 0) { Write-Error "Assembly Module Failed"; exit 1 }

# 3. Run Analysis
Write-Host "`n>>> [Module 3] Analysis & Metrics" -ForegroundColor Cyan
.\run_analysis.ps1
if ($LASTEXITCODE -ne 0) { Write-Error "Analysis Module Failed"; exit 1 }

Write-Host "`n>>> Master Pipeline Completed Successfully! check logs in ../results/logs" -ForegroundColor Green
