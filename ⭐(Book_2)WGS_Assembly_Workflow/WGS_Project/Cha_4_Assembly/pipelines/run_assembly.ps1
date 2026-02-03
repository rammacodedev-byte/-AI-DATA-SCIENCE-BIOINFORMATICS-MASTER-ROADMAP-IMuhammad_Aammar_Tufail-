# run_assembly.ps1
# WGS Pipeline - Step 2: Assembly

# Parameters
param (
    [string]$InputReadDir = "..\..\Cha_2_Data_Preprocessing\00_raw_reads\short_reads",
    [string]$OutputDir = "..\results",
    [string]$Metadata = "..\..\Cha_2_Data_Preprocessing\00_raw_reads\short_reads\metadata.csv"
)

# Import Utils
. "$PSScriptRoot\utils.ps1"

try {
    Initialize-Logging "run_assembly"
    Write-LogMessage "Starting Assembly Pipeline" "INFO"
    
    # Setup Directories
    $InputReadDir = Resolve-Path $InputReadDir
    $AssemblyBaseDir = Join-Path $OutputDir "spades_assembly"
    if (-not (Test-Path $AssemblyBaseDir)) { New-Item -ItemType Directory -Path $AssemblyBaseDir | Out-Null }
    
    # Check Tool
    # Assuming spades.py is in PATH or wrapped via python
    if (-not (Test-ToolAvailability "SPAdes" "spades.py")) {
        Write-LogMessage "SPAdes not found in PATH directly. Checking via python..." "WARNING"
        # We will allow execution to proceed assuming user has python configured as per previous steps
    }

    # Parse Metadata
    if (Test-Path $Metadata) {
        Write-LogMessage "Reading Metadata: $Metadata" "INFO"
        $csv = Import-Csv $Metadata
        
        foreach ($row in $csv) {
            $runID = $row.Run
            Write-LogMessage "Processing Sample: $runID" "INFO"
            
            # Auto-detect paired files based on Run ID
            $R1 = Join-Path $InputReadDir "${runID}_1.fastq.gz"
            $R2 = Join-Path $InputReadDir "${runID}_2.fastq.gz"
            
            if ((Test-Path $R1) -and (Test-Path $R2)) {
                $SampleDir = Join-Path $AssemblyBaseDir $runID
                if (-not (Test-Path $SampleDir)) { New-Item -ItemType Directory -Path $SampleDir | Out-Null }
                
                Write-LogMessage "  Found Paired Reads: $R1, $R2" "INFO"
                Write-LogMessage "  Output Directory: $SampleDir" "INFO"
                
                # Run SPAdes
                $cmd = "python"
                $spadesArgs = @("spades.py", "-1", $R1, "-2", $R2, "-o", $SampleDir, "--careful")
                
                Write-LogMessage "  Executing: $cmd $spadesArgs" "INFO"
                # Using Start-Process to capture exit code cleanly or strict execution
                # But simple invocation is often easier for logging
                & $cmd $spadesArgs
                
                if ($LASTEXITCODE -eq 0) {
                    Write-LogMessage "  Assembly Finished for $runID" "SUCCESS"
                    if (Test-Path (Join-Path $SampleDir "contigs.fasta")) {
                        Write-LogMessage "  Contigs found." "SUCCESS"
                    }
                }
                else {
                    Write-LogMessage "  Assembly Failed for $runID" "ERROR"
                }
            }
            else {
                Write-LogMessage "  Missing read files for $runID" "WARNING"
            }
        }
    }
    else {
        # Fallback to old behavior if metadata missing
        Write-LogMessage "Metadata file not found ($Metadata). Falling back to folder scan." "WARNING"
        # ... (Old logic could go here, but strictly following 'Improvement' to use metadata)
        throw "Metadata file required for this simplified module."
    }
    
    Write-LogMessage "Assembly Pipeline completed." "SUCCESS"
}
catch {
    Write-LogMessage "Pipeline Failed: $_" "ERROR"
    exit 1
}
