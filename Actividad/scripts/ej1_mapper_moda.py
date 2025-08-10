#!/usr/bin/env python3
import sys

for line in sys.stdin:
    line = line.strip()
    if not line:
        continue
    parts = line.split()
    if len(parts) != 2:
        # soporta 'persona gasto'
        continue
    persona, gasto = parts
    print(f"{persona}\t{gasto}")
