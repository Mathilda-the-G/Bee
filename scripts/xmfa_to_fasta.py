"""
Make a core alignment (FASTA) from a progressiveMauve XMFA:
keep the blocks found in every genome and join them, one sequence per genome.

Usage (plain Python 3):
    python3 scripts/xmfa_to_fasta.py results/progressivemauve/fructo6.xmfa results/progressivemauve/fructo6_core.fasta
"""

import re
import sys

xmfa, out = sys.argv[1], sys.argv[2]

names = {}               # genome number -> name (accession from the file path)
blocks = [{}]            # one dict per block: genome number -> sequence
current = None

with open(xmfa) as fh:
    for line in fh:
        line = line.strip()
        if line.startswith("#Sequence") and "File" in line:
            number = int(re.search(r"#Sequence(\d+)File", line).group(1))
            names[number] = re.search(r"GC[AF]_\d+\.\d", line).group(0)
        elif line.startswith(">"):
            number, coords = line[1:].split()[0].split(":")
            if coords == "0-0":              # genome missing from this block (only gaps)
                current = None
                continue
            current = int(number)
            blocks[-1][current] = ""
        elif line.startswith("="):           # end of block
            blocks.append({})
        elif current is not None and line and not line.startswith("#"):
            blocks[-1][current] += line.upper()

core = [b for b in blocks if len(b) == len(names)]   # blocks with every genome

with open(out, "w") as fh:
    for number in sorted(names):
        fh.write(f">{names[number]}\n")
        fh.write("".join(b[number] for b in core) + "\n")

print(f"{len(core)} of {len(blocks) - 1} blocks are in all {len(names)} genomes")
