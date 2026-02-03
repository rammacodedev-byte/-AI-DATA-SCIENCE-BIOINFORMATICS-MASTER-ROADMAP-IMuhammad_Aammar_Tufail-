# run_filtering.ps1
# WGS Pipeline - Advanced Step: Read Filtering (fastp)

# Parameters
param (
    [string]$InputReadDir = "..\..\Cha_2_Data_Preprocessing\00_raw_reads\short_reads",
    [string]$OutputDir = "..\..\Cha_2_Data_Preprocessing\01_processed_reads",
    [string]$Metadata = "..\..\Cha_2_Data_Preprocessing\00_raw_reads\short_reads\metadata.csv"
)

# Import Utils
. "$PSScriptRoot\utils.ps1"

try {
    Initialize-Logging "run_filtering"
    Write-LogMessage "Starting Advanced QC Filtering (fastp)" "INFO"
    
    # Setup Directories
    $InputReadDir = Resolve-Path $InputReadDir
    
    # Create Output Dir if not exists
    if (-not (Test-Path $OutputDir)) { 
        New-Item -ItemType Directory -Path $OutputDir | Out-Null 
        Write-LogMessage "Created processed reads directory: $OutputDir" "INFO"
    }
    
    # Check Tool
    if (-not (Test-ToolAvailability "fastp" "fastp")) {
        throw "fastp is not installed or not in PATH."
    }

    # Parse Metadata
    if (Test-Path $Metadata) {
        Write-LogMessage "Reading Metadata: $Metadata" "INFO"
        $csv = Import-Csv $Metadata
        
        foreach ($row in $csv) {
            $runID = $row.Run
            Write-LogMessage "Processing Sample: $runID" "INFO"
            
            # Input Files
            $R1 = Join-Path $InputReadDir "${runID}_1.fastq.gz"
            $R2 = Join-Path $InputReadDir "${runID}_2.fastq.gz"
            
            # Output Files
            $OutR1 = Join-Path $OutputDir "${runID}_1_clean.fastq.gz"
            $OutR2 = Join-Path $OutputDir "${runID}_2_clean.fastq.gz"
            $HtmlReport = Join-Path $OutputDir "${runID}_fastp.html"
            $JsonReport = Join-Path $OutputDir "${runID}_fastp.json"
            
            if ((Test-Path $R1) -and (Test-Path $R2)) {
                
                # fastp command
                # Detect adapters, trim quality, etc.
                $cmd = "fastp"
                $fastpArgs = @("-i", $R1, "-I", $R2, "-o", $OutR1, "-O", $OutR2, "-h", $HtmlReport, "-j", $JsonReport)
                
                Write-LogMessage "  Running processing..." "INFO"
                & $cmd $fastpArgs
                
                if ($LASTEXITCODE -eq 0) {
                    Write-LogMessage "  Filtering Finished for $runID" "SUCCESS"
                }
                else {
                    Write-LogMessage "  Filtering Failed for $runID" "ERROR"
                }
            }
            else {
                Write-LogMessage "  Missing raw read files for $runID" "WARNING"
            }
        }
    }
    else {
        Write-LogMessage "Metadata file required for accurate pairing." "ERROR"
        exit 1
    }
    
    Write-LogMessage "Filtering Pipeline completed. Clean reads in $OutputDir" "SUCCESS"
}
catch {
    Write-LogMessage "Pipeline Failed: $_" "ERROR"
    exit 1
}
