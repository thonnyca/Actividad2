#!/usr/bin/env bash
set -euo pipefail

STREAMING_JAR=$(/opt/actividad2/helpers/find_streaming_jar.sh)

# Usa el archivo real si existe; si no, usa la muestra
INPUT_FILE="/opt/actividad2/data/cite75_99.txt"
if [ ! -f "$INPUT_FILE" ]; then
  INPUT_FILE="/opt/actividad2/data/cite75_99_sample.csv"
  echo "Aviso: usando muestra: $INPUT_FILE"
fi

hdfs dfs -rm -r -f /user/root/output2 || true
hdfs dfs -mkdir -p /user/root/input2
hdfs dfs -put -f "$INPUT_FILE" /user/root/input2/

hadoop jar "$STREAMING_JAR"       -D mapred.reduce.tasks=1       -input /user/root/input2/$(basename "$INPUT_FILE")       -output /user/root/output2       -mapper /opt/actividad2/scripts/ej2_mapper_patentes.py       -reducer /opt/actividad2/scripts/ej2_reducer_patentes.py

echo "== Resultado Ejercicio 2 =="
hdfs dfs -cat /user/root/output2/part-* | head -n 50
