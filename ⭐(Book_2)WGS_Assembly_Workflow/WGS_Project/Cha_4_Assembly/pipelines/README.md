# WGS Assembly Pipeline (PowerShell)

## Overview
This pipeline automates the Quality Control and Assembly steps for WGS data using PowerShell.

**Location**: `WGS_Project/Cha_4_Assembly/pipelines/workflow.ps1`

## Prerequisites
Ensure the following tools are installed and available in your system PATH:
- **FastQC** (`fastqc`)
- **SPAdes** (`spades.py` or `python spades.py`)

## Usage

1. Open PowerShell.
2. Navigate to the script directory:
   ```powershell
   cd "path\to\WGS_Project\Cha_4_Assembly\pipelines"
   ```
3. Run the script:
   ```powershell
   .\workflow.ps1
   ```

### Custom Inputs
You can override the default input/output directories:
```powershell
.\workflow.ps1 -InputReadDir "path\to\reads" -OutputDir "path\to\results"
```

## Workflow Steps
1.  **Define Working Directories**: Sets up `fastqc_reports` and `spades_assembly` folders in the results directory.
2.  **FastQC**: Scans for `.fastq.gz` files and runs FastQC on them.
3.  **SPAdes**: Identifies paired-end reads (e.g., `_1.fastq.gz`, `_2.fastq.gz`) and executes the SPAdes hybrid assembler.
4.  **Summary**: Outputs the locations of generated reports and contigs.

## Outputs
- **QC Reports**: `../results/fastqc_reports/`
- **Assembly**: `../results/spades_assembly/` (contains `contigs.fasta`)
