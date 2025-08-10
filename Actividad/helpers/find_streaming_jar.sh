#!/usr/bin/env bash
# Busca la ruta del JAR de Hadoop Streaming en el contenedor
# Compatible con Hadoop 2.7.x del image base
STREAMING_JAR=$(ls /usr/local/hadoop/share/hadoop/tools/lib/hadoop-streaming-*.jar 2>/dev/null | head -n1)
if [ -z "$STREAMING_JAR" ]; then
  echo "No se encontró hadoop-streaming-*.jar" >&2
  exit 1
fi
echo "$STREAMING_JAR"
