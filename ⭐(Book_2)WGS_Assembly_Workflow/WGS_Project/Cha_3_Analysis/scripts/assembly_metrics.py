import sys
import os

def calculate_metrics(fasta_file):
    """
    Calculates assembly metrics from a FASTA file.
    """
    if not os.path.exists(fasta_file):
        print(f"Error: File '{fasta_file}' not found.")
        return

    lengths = []
    gc_count = 0
    total_len = 0

    # Coverage Calculation
    coverages = []

    try:
        with open(fasta_file, 'r') as f:
            seq_len = 0
            for line in f:
                line = line.strip()
                if line.startswith(">"):
                    if seq_len > 0:
                        lengths.append(seq_len)
                    # Parse coverage from header: >NODE_1_length_1000_cov_20.5
                    if "_cov_" in line:
                        try:
                            cov = float(line.split("_cov_")[-1])
                            coverages.append(cov)
                        except ValueError:
                            pass
                    seq_len = 0
                else:
                    seq_len += len(line)
                    gc_count += line.count('G') + line.count('g') + line.count('C') + line.count('c')
                    total_len += len(line)
            if seq_len > 0:
                lengths.append(seq_len)
    except Exception as e:
        print(f"Error reading file: {e}")
        return

    if not lengths:
        print("No sequences found.")
        return

    lengths.sort(reverse=True)
    num_contigs = len(lengths)
    max_len = lengths[0]
    min_len = lengths[-1]
    avg_len = total_len / num_contigs
    gc_content = (gc_count / total_len) * 100 if total_len > 0 else 0
    avg_coverage = sum(coverages) / len(coverages) if coverages else 0.0

    # N50 Calculation
    n50 = 0
    l50 = 0
    cum_len = 0
    half_total = total_len / 2

    for i, l in enumerate(lengths):
        cum_len += l
        if cum_len >= half_total:
            n50 = l
            l50 = i + 1
            break

    print("-" * 30)
    print(f"Assembly Metrics for: {os.path.basename(fasta_file)}")
    print("-" * 30)
    print(f"Total Length:      {total_len:,} bp")
    print(f"Number of Contigs: {num_contigs}")
    print(f"GC Content:        {gc_content:.2f}%")
    print(f"Largest Contig:    {max_len:,} bp")
    print(f"Smallest Contig:   {min_len:,} bp")
    print(f"Average Length:    {avg_len:.2f} bp")
    print(f"N50:               {n50:,} bp")
    print(f"L50:               {l50}")
    print(f"Avg Coverage:      {avg_coverage:.2f}x")
    print("-" * 30)

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python assembly_metrics.py <path_to_contigs.fasta>")
    else:
        calculate_metrics(sys.argv[1])
