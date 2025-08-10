#!/usr/bin/env bash
set -euo pipefail

STREAMING_JAR=$(/opt/actividad2/helpers/find_streaming_jar.sh)

hdfs dfs -rm -r -f /user/root/output1 || true
hdfs dfs -mkdir -p /user/root/input1
hdfs dfs -put -f /opt/actividad2/data/EjemploModa.txt /user/root/input1/

hadoop jar "$STREAMING_JAR"       -D mapred.reduce.tasks=1       -input /user/root/input1/EjemploModa.txt       -output /user/root/output1       -mapper /opt/actividad2/scripts/ej1_mapper_moda.py       -reducer /opt/actividad2/scripts/ej1_reducer_moda.py

echo "== Resultado Ejercicio 1 =="
hdfs dfs -cat /user/root/output1/part-* | head -n 50
