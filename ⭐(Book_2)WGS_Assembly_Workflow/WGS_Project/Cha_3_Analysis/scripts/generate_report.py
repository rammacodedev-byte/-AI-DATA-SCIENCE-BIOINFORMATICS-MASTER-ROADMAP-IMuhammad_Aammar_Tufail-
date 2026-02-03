import os
import glob
import datetime

# Configuration
PROJECT_ROOT = "../../../" # Relative to script location in Cha_3_Analysis/scripts or similar
OUTPUT_FILE = "../../SUMMARY_REPORT.md"
FASTQC_DIR = "../../Cha_4_Assembly/results/fastqc_reports"
SPADES_DIR = "../../Cha_4_Assembly/results/spades_assembly"

def find_files(directory, pattern):
    return glob.glob(os.path.join(directory, pattern))

def generate_report():
    print("Generating Summary Report...")
    
    with open(OUTPUT_FILE, 'w') as report:
        # Header
        report.write(f"# WGS Project Summary Report\n")
        report.write(f"**Date**: {datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n\n")
        report.write("---\n\n")
        
        # 1. Quality Control Section
        report.write("## 1. Quality Control (FastQC)\n")
        html_reports = find_files(FASTQC_DIR, "*.html")
        if html_reports:
            report.write(f"Found {len(html_reports)} FastQC reports:\n")
            for r in html_reports:
                name = os.path.basename(r)
                report.write(f"- [{name}]({r})\n")
        else:
            report.write("No FastQC reports found.\n")
        report.write("\n")
        
        # 2. Assembly Section
        report.write("## 2. Assembly (SPAdes)\n")
        if os.path.exists(SPADES_DIR):
            samples = [d for d in os.listdir(SPADES_DIR) if os.path.isdir(os.path.join(SPADES_DIR, d))]
            report.write(f"Found {len(samples)} assembly output folders:\n")
            
            for sample in samples:
                sample_path = os.path.join(SPADES_DIR, sample)
                contigs = os.path.join(sample_path, "contigs.fasta")
                status = "✅ Completed" if os.path.exists(contigs) else "❌ Incomplete"
                
                report.write(f"### Sample: {sample}\n")
                report.write(f"- Status: {status}\n")
                if os.path.exists(contigs):
                    size = os.path.getsize(contigs)
                    report.write(f"- Contigs File Size: {size / 1024:.2f} KB\n")
        else:
            report.write("No Assembly results found.\n")
        report.write("\n")

    print(f"Report generated: {os.path.abspath(OUTPUT_FILE)}")

if __name__ == "__main__":
    generate_report()
