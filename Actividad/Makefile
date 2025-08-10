.PHONY: build up shell stop clean run-ej1 run-ej2 results

build:
	docker compose build

up:
	docker compose up -d && sleep 5 && docker exec -it actividad2-hadoop bash -lc "/usr/local/hadoop/bin/hdfs dfs -mkdir -p /user/root"

shell:
	docker exec -it actividad2-hadoop bash

stop:
	docker compose down

clean:
	rm -rf results/* || true
	docker compose down -v

run-ej1:
	docker exec -it actividad2-hadoop bash -lc "/opt/actividad2/helpers/run_ej1.sh"

run-ej2:
	docker exec -it actividad2-hadoop bash -lc "/opt/actividad2/helpers/run_ej2.sh"

results:
	docker exec -it actividad2-hadoop bash -lc "hdfs dfs -cat /user/root/output1/part-* | head -n 50"
	docker exec -it actividad2-hadoop bash -lc "hdfs dfs -cat /user/root/output2/part-* | head -n 50"
