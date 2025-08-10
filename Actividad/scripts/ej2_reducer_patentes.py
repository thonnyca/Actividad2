#!/usr/bin/env python3
import sys

current_patente = None
citantes = []

def flush(patente, lista):
    if not patente:
        return
    # ordenar numéricamente
    try:
        ordenados = sorted(lista, key=lambda x: int(x))
    except ValueError:
        ordenados = sorted(lista)
    print(f"{patente}\t{','.join(ordenados)}")

for line in sys.stdin:
    line = line.strip()
    if not line:
        continue
    try:
        patente, citante = line.split('\t')
    except ValueError:
        continue
    if current_patente is None:
        current_patente = patente
    if patente != current_patente:
        flush(current_patente, citantes)
        current_patente = patente
        citantes = [citante]
    else:
        citantes.append(citante)

flush(current_patente, citantes)
