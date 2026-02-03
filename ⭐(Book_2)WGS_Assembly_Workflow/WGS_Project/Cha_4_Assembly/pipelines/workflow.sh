#!/bin/bash
# ===========================================
# WGS Project – Short Reads Assembly Script
# Professional & Advanced Version
# ===========================================

# -----------------------------
# 0️⃣ Setup Environment Variables
# -----------------------------
# Get the absolute path of the script directory to handle relative paths correctly
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$(dirname "$SCRIPT_DIR")")" # Go up to WGS_Project

# Set directories (Relative to script location for portability)
RAW_READS_DIR="$PROJECT_ROOT/Cha_2_Data_Preprocessing/00_raw_reads/short_reads"
ASSEMBLY_OUTPUT_DIR="$PROJECT_ROOT/Cha_4_Assembly/results/short_reads_only_assembly/spades_output"
BANDAGE_DIR="$PROJECT_ROOT/Cha_2_Data_Preprocessing/tools/Bandage"

# Resource settings
THREADS=8       # Number of CPU threads
MEMORY=32       # Max memory in GB for SPAdes

# Create output directories
mkdir -p "$ASSEMBLY_OUTPUT_DIR"
mkdir -p "$ASSEMBLY_OUTPUT_DIR/fastqc_reports"
mkdir -p "$ASSEMBLY_OUTPUT_DIR/logs"

echo ">>> WGS Pipeline Started"
echo "    Raw Reads: $RAW_READS_DIR"
echo "    Output:    $ASSEMBLY_OUTPUT_DIR"

# -----------------------------
# 1️⃣ Automated Paired-End Detection
# -----------------------------
# Enable nullglob to handle no matches gracefully
shopt -s nullglob
LEFT_READS=("$RAW_READS_DIR"/*_1.fastq.gz)
RIGHT_READS=("$RAW_READS_DIR"/*_2.fastq.gz)
shopt -u nullglob

# Check if paired-end reads exist
if [ ${#LEFT_READS[@]} -eq 0 ] || [ ${#RIGHT_READS[@]} -eq 0 ]; then
    echo "❌ No paired-end reads found in $RAW_READS_DIR"
    exit 1
fi

echo "✅ Detected ${#LEFT_READS[@]} paired-end read files."

# -----------------------------
# 2️⃣ Quality Control (FastQC)
# -----------------------------
echo "🔍 Running FastQC..."
if command -v fastqc &> /dev/null; then
    fastqc -o "$ASSEMBLY_OUTPUT_DIR/fastqc_reports" "${LEFT_READS[@]}" "${RIGHT_READS[@]}" \
        > "$ASSEMBLY_OUTPUT_DIR/logs/fastqc.log" 2>&1
    echo "✅ FastQC complete. Reports in $ASSEMBLY_OUTPUT_DIR/fastqc_reports"
else
    echo "⚠️  FastQC not found. Skipping QC step."
fi

# -----------------------------
# 3️⃣ SPAdes Assembly (Short Reads Only)
# -----------------------------
echo "🧬 Running SPAdes assembly..."
if command -v spades.py &> /dev/null; then
    spades.py \
        --careful \
        -1 "${LEFT_READS[@]}" \
        -2 "${RIGHT_READS[@]}" \
        -o "$ASSEMBLY_OUTPUT_DIR" \
        -t $THREADS \
        -m $MEMORY \
        > "$ASSEMBLY_OUTPUT_DIR/logs/spades.log" 2>&1

    # 4️⃣ Post-Assembly Verification
    if [ -f "$ASSEMBLY_OUTPUT_DIR/contigs.fasta" ] && [ -f "$ASSEMBLY_OUTPUT_DIR/scaffolds.fasta" ]; then
        echo "✅ SPAdes assembly completed successfully!"
        echo "    Contigs: $ASSEMBLY_OUTPUT_DIR/contigs.fasta"
        echo "    Scaffolds: $ASSEMBLY_OUTPUT_DIR/scaffolds.fasta"
    else
        echo "❌ SPAdes assembly failed. Check logs: $ASSEMBLY_OUTPUT_DIR/logs/spades.log"
        exit 1
    fi
else
    echo "❌ SPAdes (spades.py) not found in PATH."
    exit 1
fi

# -----------------------------
# 5️⃣ Prepare Assembly Graph for Bandage
# -----------------------------
if [ -f "$ASSEMBLY_OUTPUT_DIR/assembly_graph.gfa" ]; then
    # Ensure Bandage dir exists if we are copying to it, though strictly Bandage is a tool not a data dir.
    # We will copy it to results for easier access or specific visualization folder
    VIS_DIR="$PROJECT_ROOT/Cha_4_Assembly/results/visualization"
    mkdir -p "$VIS_DIR"
    cp "$ASSEMBLY_OUTPUT_DIR/assembly_graph.gfa" "$VIS_DIR/"
    echo "✅ Assembly graph copied to $VIS_DIR for Bandage."
else
    echo "⚠️ Assembly graph not found."
fi

echo ">>> Pipeline Finished Successfully."
