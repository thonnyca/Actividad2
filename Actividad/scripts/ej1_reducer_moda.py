#!/usr/bin/env python3
import sys
from collections import Counter

current_persona = None
gastos = []

def flush(persona, gastos):
    if not persona:
        return
    if not gastos:
        return
    c = Counter(gastos).most_common(1)[0][0]
    print(f"{persona}\t{c}")

for line in sys.stdin:
    line = line.strip()
    if not line:
        continue
    try:
        persona, gasto = line.split('\t')
    except ValueError:
        continue
    if current_persona is None:
        current_persona = persona
    if persona != current_persona:
        flush(current_persona, gastos)
        current_persona = persona
        gastos = [gasto]
    else:
        gastos.append(gasto)

flush(current_persona, gastos)
