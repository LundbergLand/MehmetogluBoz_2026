
"""
Sequence similarity analysis of crtI-targeting guide RNAs
against their corresponding Sphingomonas genomes using Bowtie2.

Requirements: Python 3, Bowtie2 and pre-built genome indexes.
"""

import subprocess
from pathlib import Path
import csv

# ---------- CONFIGURATION ----------

bowtie_indexes = {
    "FR1": "./bowtie2_indexes/FR1",
    "Sbl217": "./bowtie2_indexes/Sbl217",
    "Sph0131": "./bowtie2_indexes/Sph0131",
    "Sph0140": "./bowtie2_indexes/Sph0140",
    "Sph0247": "./bowtie2_indexes/Sph0247"
}

# Guide RNA sequences

gRNAs = {
    "FR1": "ATCGTCATCGGATCGGGATTCGGCGGGCTGGC",
    "Sbl217": "ATCGTCATCGGTGCCGGGTTCGGCGGGCTCGC",
    "Sph0131": "ATCGTCATCGGCGCAGGGTTTGGCGGGCTGGC",
    "Sph0140": "ATCGTCATCGGAGCGGGGTTCGGCGGATTGGC",
    "Sph0247": "ATTGTCATCGGTGCAGGGTTTGGCGGGCTGGC"
}

# Output directories

tmp_folder = Path("./tmp_gRNAs_crti")
sam_folder = Path("./bowtie_offtarget_crti")
output_csv = sam_folder / "crti_offtarget_summary.csv"

tmp_folder.mkdir(exist_ok=True)
sam_folder.mkdir(exist_ok=True)

# ---------- ALIGNMENT PARAMETERS ----------

seed_length = 5
max_mismatches_remaining = 20
seed_slide = 6
max_seeds = 10

# ---------- FUNCTIONS ----------

def align_gRNA_to_genome(grna_name, grna_seq, genome_name, index_prefix):
    """Align a guide RNA to its corresponding genome using Bowtie2."""

    tmp_fasta = tmp_folder / f"{grna_name}.fasta"
    with open(tmp_fasta, "w") as f:
        f.write(f">{grna_name}\n{grna_seq}\n")

    sam_out = sam_folder / f"{grna_name}_to_{genome_name}.sam"

    cmd = [
        "bowtie2",
        "-x", index_prefix,
        "-f", str(tmp_fasta),
        "-a",
        "--end-to-end",
        "-N", "0",
        "-L", str(seed_length),
        "-i", f"S,{seed_slide},0",
        "-D", str(max_seeds),
        "--score-min", f"L,0,-{max_mismatches_remaining}",
        "-S", str(sam_out)
    ]

    print(f"Aligning {grna_name} to {genome_name}...")
    subprocess.run(cmd, check=True)
    return sam_out


def parse_sam_to_csv(sam_files, csv_file):
    """Extract alignment information from SAM files into a CSV summary."""

    with open(csv_file, "w", newline="") as csvf:
        writer = csv.writer(csvf)
        writer.writerow(["gRNA", "Genome", "Position", "Strand", "Mismatches"])

        for sam_path in sam_files:
            genome = sam_path.name.split("_to_")[-1].replace(".sam", "")
            grna = sam_path.name.split("_to_")[0]

            with open(sam_path) as f:
                for line in f:
                    if line.startswith("@"):
                        continue

                    fields = line.strip().split("\t")
                    pos = int(fields[3])
                    strand = "-" if fields[1] == "16" else "+"
                    mismatches = 0

                    # Extract edit distance from the NM tag
                    for item in fields[11:]:
                        if item.startswith("NM:i:"):
                            mismatches = int(item.replace("NM:i:", ""))

                    writer.writerow([grna, genome, pos, strand, mismatches])


# ---------- MAIN ----------

if __name__ == "__main__":
    all_sam_files = []

    for genome_name, index_prefix in bowtie_indexes.items():
        if genome_name in gRNAs:
            grna_seq = gRNAs[genome_name]
            sam_file = align_gRNA_to_genome(
                genome_name, grna_seq, genome_name, index_prefix
            )
            all_sam_files.append(sam_file)

    parse_sam_to_csv(all_sam_files, output_csv)
    print(f"Done! Results in {output_csv}")
