# Actividad 2 — Hadoop MapReduce (Docker listo)

Contenedor **single-node Hadoop 2.7.1** con **Python 3** y scripts para ejecutar los dos ejercicios con **Hadoop Streaming**.

## Requisitos
- Docker y Docker Compose v2 instalados.

## Estructura
```
.
├── Dockerfile
├── docker-compose.yml
├── Makefile
├── helpers/
│   ├── find_streaming_jar.sh
│   ├── run_ej1.sh
│   └── run_ej2.sh
├── scripts/
│   ├── ej1_mapper_moda.py
│   ├── ej1_reducer_moda.py
│   ├── ej2_mapper_patentes.py
│   └── ej2_reducer_patentes.py
├── data/
│   ├── EjemploModa.txt
│   └── cite75_99_sample.csv
└── results/ (creada en runtime)
```

## Uso rápido
```bash
make build
make up
make run-ej1   # Moda de gastos por persona
make run-ej2   # Patentes citadas -> citantes
make results   # Ver primeras líneas de resultados
make shell     # Entrar al contenedor si deseas
```

**Salida de Ejercicio 2**: formato `patente<TAB>citante1,citante2,...` con lista **ordenada** y **sin espacios**. La cabecera `"CITING","CITED"` se ignora automáticamente.

## Datos
- `data/EjemploModa.txt` trae el ejemplo del enunciado ampliado.
- `data/cite75_99_sample.csv` es una muestra mínima con cabecera para pruebas rápidas.
  Para ejecutar con el archivo completo oficial, copia `cite75_99.txt` a `data/` y edita `helpers/run_ej2.sh` si es necesario.

## Entrega
- Toma capturas de:
  - ejecución de `make run-ej1` y `make run-ej2`
  - salida con `hdfs dfs -cat /user/root/output*/part-* | head -n 20`
  - UIs web: HDFS (http://localhost:50070) y YARN (http://localhost:8088)
- Empaqueta tu evidencia y códigos como pide el PDF.
```
