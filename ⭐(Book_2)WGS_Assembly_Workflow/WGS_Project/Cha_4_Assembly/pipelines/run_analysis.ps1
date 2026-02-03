# run_analysis.ps1
# WGS Pipeline - Step 3: Analysis & Metrics

param (
    [string]$AssemblyBaseDir = "..\results\spades_assembly",
    [string]$AnalysisScript = "..\..\Cha_3_Analysis\scripts\assembly_metrics.py"
)

# Import Utils
. "$PSScriptRoot\utils.ps1"

try {
    Setup-Logging "run_analysis"
    Log-Message "Starting Analysis Pipeline" "INFO"
    
    $AssemblyBaseDir = Resolve-Path $AssemblyBaseDir
    $AnalysisScript = Resolve-Path $AnalysisScript
    
    # Iterate through all sample folders in Assembly Dir
    $samples = Get-ChildItem -Path $AssemblyBaseDir -Directory
    
    foreach ($sample in $samples) {
        $contigs = Join-Path $sample.FullName "contigs.fasta"
        
        if (Test-Path $contigs) {
            Log-Message "Analyzing Sample: $($sample.Name)" "INFO"
            
            # Run Python Script
            python $AnalysisScript $contigs
            
            # Note: The py script prints to stdout. We rely on console logs.
            # To log to file, we might pipe, but PowerShell piping of python output can be tricky with colors.
            # For now, it shows in console.
        }
        else {
            Log-Message "No contigs.fasta found for $($sample.Name)" "WARNING"
        }
    }
    
    Log-Message "Analysis completed." "SUCCESS"
}
catch {
    Log-Message "Analysis Failed: $_" "ERROR"
    exit 1
}
