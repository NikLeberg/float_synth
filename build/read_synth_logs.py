#!/usr/bin/env python3

import sys, re
from pathlib import Path

QUARTUS_DIR = Path("quartus")
VARIANTS = ["base", "opt", "altera", "flopoco"]
USAGE_FILE_POSTFIX = "_usage.log"
FMAX_FILE_POSTFIX = "_fmax.log"

def help():
    print("Read Quartus synthesis logs for given design.")
    print(f"\tUsage: {sys.argv[0]} <design>")

def read_usage(path: Path) -> tuple:
    with open(path) as f:
        usage = f.readlines()[6]
    p = re.compile(r"^;    \|.+\| +; (?P<lut_cnt>\d+) \(\d+\).+ ; (?P<ff_cnt>\d+) \(\d+\)")
    m = p.search(usage)
    return (int(m.group("lut_cnt")), int(m.group("ff_cnt")))

def read_fmax(path: Path) -> float:
    with open(path) as f:
        usage = f.readlines()[5]
    p = re.compile(r"^; (?P<fmax>[\d.]+) MHz ;")
    m = p.search(usage)
    return float(m.group("fmax"))

def read_variant(design: str, variant: str) -> tuple:
    lut, ff = read_usage(QUARTUS_DIR / design / (variant + USAGE_FILE_POSTFIX))
    fmax = read_fmax(QUARTUS_DIR / design / (variant + FMAX_FILE_POSTFIX))
    return (lut, ff, int(fmax)) # floor of fmax

def read_design(design: str) -> list:
    out = []
    for variant in VARIANTS:
        out.append(read_variant(design, variant))
    return out

def format_md_table(design: str, usage: list) -> str:
    table = f"| {design} |              ??? | " # unknown function
    for variant in usage:
        table += " | ".join([str(v) for v in variant])
        table += " |     ??? | " # unknown latency
    return table

def main():
    if len(sys.argv) < 2:
        help()
        exit(1)

    design = sys.argv[1]
    usage = read_design(design)
    table = format_md_table(design, usage)
    print(table)

if __name__ == "__main__":
    main()
