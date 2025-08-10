#!/usr/bin/env python3
import sys

for line in sys.stdin:
    line = line.strip()
    if not line:
        continue
    # Ignorar cabecera posible
    if line.startswith('"CITING"') or line.startswith('CITING'):
        continue
    # Quitar comillas si existieran y espacios
    line = line.replace('"', '')
    parts = [p.strip() for p in line.split(',')]
    if len(parts) != 2:
        continue
    citing, cited = parts
    if citing and cited:
        print(f"{cited}\t{citing}")
