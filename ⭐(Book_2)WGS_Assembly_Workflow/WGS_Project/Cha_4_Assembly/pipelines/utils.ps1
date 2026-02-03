# utils.ps1
# Shared utility functions for WGS pipeline

$LogDir = "..\results\logs"

function Initialize-Logging {
    param (
        [string]$LogName = "pipeline_log"
    )
    if (-not (Test-Path $LogDir)) { New-Item -ItemType Directory -Path $LogDir | Out-Null }
    
    $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
    $global:LogFile = Join-Path $LogDir "${LogName}_${timestamp}.txt"
    Write-Host "Logging to: $global:LogFile" -ForegroundColor Gray
}

function Write-LogMessage {
    param (
        [string]$Message,
        [string]$Level = "INFO"
    )
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $formattedMsg = "[$timestamp] [$Level] $Message"
    
    # Console Output with Colors
    switch ($Level) {
        "INFO" { Write-Host $formattedMsg -ForegroundColor Cyan }
        "SUCCESS" { Write-Host $formattedMsg -ForegroundColor Green }
        "WARNING" { Write-Host $formattedMsg -ForegroundColor Yellow }
        "ERROR" { Write-Host $formattedMsg -ForegroundColor Red }
        Default { Write-Host $formattedMsg }
    }
    
    # File Output
    if ($global:LogFile) {
        Add-Content -Path $global:LogFile -Value $formattedMsg
    }
}

function Test-ToolAvailability {
    param (
        [string]$ToolName,
        [string]$Command
    )
    try {
        if (Get-Command $Command -ErrorAction SilentlyContinue) {
            Write-LogMessage "Tool found: $ToolName" "INFO"
            return $true
        }
        else {
            Write-LogMessage "Tool NOT found: $ToolName ($Command)" "ERROR"
            return $false
        }
    }
    catch {
        Write-LogMessage "Error checking tool ${ToolName}: $_" "ERROR"
        return $false
    }
}
