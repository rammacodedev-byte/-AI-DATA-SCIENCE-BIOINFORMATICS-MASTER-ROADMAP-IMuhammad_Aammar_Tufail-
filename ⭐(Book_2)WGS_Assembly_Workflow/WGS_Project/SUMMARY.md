# WGS Project – Advanced Actionable Pipeline Guide

This guide provides a **professional-grade workflow** for verifying, processing, assembling, and analyzing Whole Genome Sequencing (WGS) data with automation, logging, and reproducibility in mind.

---

## 1️⃣ Project Verification and Initialization
**Goal**: Ensure your environment and directory structure are ready for pipeline execution.  

**Check Directory Structure**:
```text
WGS_Project/
├── Cha_1_Literature/
├── Cha_2_Data_Preprocessing/
├── Cha_3_Analysis/
├── Cha_4_Assembly/
└── README.md
```

**Actions**:
- Ensure PowerShell 7+ (or WSL for Linux tools) is installed.
- Verify that all tools (`fastqc`, `python`, `spades.py`, `Bandage`) are in the system PATH.
- *Optional*: Activate a Conda environment with all dependencies installed for reproducibility.

## 2️⃣ Prepare Raw Reads
**Location**: `Cha_2_Data_Preprocessing/00_raw_reads/short_reads/`

**Actions**:
- Place raw `.fastq.gz` files in this folder.
- Follow paired-end naming conventions:
    - `_1.fastq.gz` → left reads
    - `_2.fastq.gz` → right reads
- *Optional*: Include a `metadata.csv` with columns: `SampleID,Read1,Read2,Description`

## 3️⃣ Automated Quality Control (FastQC)
**Goal**: Verify sequence quality before assembly.

**Pipeline Actions**:
- The script `run_qc.ps1` scans `00_raw_reads/` for `.fastq.gz`.
- Creates `fastqc_reports/` in `Cha_4_Assembly/results/`.
- Generates both `.html` and `.zip` FastQC reports.

> **Pro Tip**: Ensure "Per base sequence quality" is predominantly green, with minimal yellow/red regions.

## 4️⃣ SPAdes Assembly (Short Reads)
**Goal**: Generate contigs and scaffolds from paired-end reads.

**Pipeline Actions**:
- `run_assembly.ps1` reads the `metadata.csv` to detect paired samples.
- Runs SPAdes in careful mode:
  ```bash
  python spades.py --careful -1 Sample_1.fastq.gz -2 Sample_2.fastq.gz -o Sample_Output/
  ```
- Stores output in `Cha_4_Assembly/results/spades_assembly/SampleID/`.

**Important Output Files**:
- `contigs.fasta` → primary assembled sequences
- `scaffolds.fasta` → scaffolded contigs
- `assembly_graph.gfa` → for visualization in Bandage
- `params.txt` & `spades.log` → detailed logs

## 5️⃣ Assembly Visualization (Bandage)
**Goal**: Inspect contig connectivity visually.

**Actions**:
- Open Bandage: `Cha_2_Data_Preprocessing/tools/Bandage/Bandage.exe`.
- Load `assembly_graph.gfa`.
- Explore:
    - Node connectivity
    - Contig paths
    - Graph statistics (nodes, edges, lengths)

> **Pro Tip**: Identify potential misassemblies or circular contigs visually.

## 6️⃣ Downstream Analysis (Jupyter Notebooks)
**Goal**: Quantitative analysis of assembly quality.

**Location**: `Cha_3_Analysis/notebooks/`

**Metrics to Compute**:
- **N50** → contig continuity
- **Total Genome Length** → completeness
- **Coverage** → using SPAdes header info or sequencing depth
- **GC Content** → genome composition

*Optional*: Compare assembled genome with reference (`Cha_2_Data_Preprocessing/02_genomes/reference_genomes/`) using QUAST or MUMmer.

## 7️⃣ Modular and Robust Automation
**Master Script**: `workflow.ps1`

**Combines all modules**:
- `utils.ps1`         # Logging & error handling
- `run_qc.ps1`        # Quality control
- `run_assembly.ps1`  # SPAdes assembly
- `run_analysis.ps1`  # Metrics & reporting
- `workflow.ps1`      # Runs all modules sequentially

**Features**:
- Auto-detection of paired-end samples from `metadata.csv`.
- Directory creation and verification.
- Real-time logging with timestamps.
- Error handling: stops on failed steps and writes to `Cha_4_Assembly/results/logs/`.

**Execution**:
```powershell
cd WGS_Project\Cha_4_Assembly\pipelines
.\workflow.ps1
```

## 8️⃣ Logging and Reproducibility
- All logs stored in: `Cha_4_Assembly/results/logs/`
- Use timestamped log files: `pipeline_YYYYMMDD_HHMMSS.log`
- *Optional*: Save environment info for reproducibility:
  ```bash
  python --version >> env.log
  pip freeze >> env.log
  ```

## 9️⃣ Advanced Improvements
### 9.1 Automated Filtering (New!)
- **Goal**: Clean raw reads (remove adapters, low quality) before assembly.
- **Script**: `run_filtering.ps1` (integrated into master workflow).
- **Tool**: Uses `fastp` (install via `install_fastp.ps1`).
- **Output**: Cleaned reads saved to `Cha_2_Data_Preprocessing/01_processed_reads/`.

### 9.2 Parallelization (New!)
- **Goal**: Speed up QC by processing multiple files at once.
- **Script**: `Cha_4_Assembly/pipelines/run_qc_parallel.ps1`.
- **Requirements**: PowerShell 7+.

### 9.3 Automated Reporting (New!)
- **Goal**: Generate a markdown summary of all pipeline results.
- **Script**: `Cha_3_Analysis/scripts/generate_report.py`.
- **Usage**: `python WGS_Project/Cha_3_Analysis/scripts/generate_report.py`.

### Other Ideas
- **Metadata Integration**: Automate sample tracking and output folder naming.
- **Automated QC Filtering**: Optionally remove low-quality reads or adapter sequences before assembly.
- **Visualization Reports**: Generate PDF summary reports combining FastQC, assembly stats, and Bandage screenshots.
- **Version Control**: Track pipeline scripts in Git for collaborative reproducibility.

## 🔟 Summary of Professional Pipeline
1.  Verify project structure & dependencies
2.  Prepare raw reads with metadata tracking
3.  Run QC with automated FastQC reporting
4.  Assemble reads using SPAdes (careful mode)
5.  Visualize assembly with Bandage
6.  Analyze metrics in Jupyter notebooks
7.  Automate steps with modular PowerShell scripts
8.  Log all results and track pipeline reproducibility
9.  Improve with parallelization, metadata automation, and reporting
