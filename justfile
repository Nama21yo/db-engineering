set shell := ["bash", "-cu"]

network := "db-lab-net"
runner_image := "db-query-runner:latest"

create-network:
	docker network create {{network}} || true

start-world:
	docker run -d --name world-pg --network {{network}} -p 5440:5432 ghusta/postgres-world-db:2.12

start-adventureworks:
	docker run -d --name adventureworks-pg --network {{network}} -p 5441:5432 chriseaton/adventureworks:postgres

build-runner:
	docker build -t {{runner_image}} sql-querying

run-all:
	docker run --rm --network {{network}} \
		-e WORLD_HOST=world-pg \
		-e WORLD_PORT=5432 \
		-e WORLD_DB=world-db \
		-e WORLD_USER=world \
		-e WORLD_PASSWORD=world123 \
		-e AW_HOST=adventureworks-pg \
		-e AW_PORT=5432 \
		-e AW_DB=postgres \
		-e AW_USER=postgres \
		{{runner_image}}

stop-world:
	docker rm -f world-pg

stop-adventureworks:
	docker rm -f adventureworks-pg

psql-world:
	docker exec -it world-pg psql -U world -d world-db

psql-adventureworks:
	docker exec -it adventureworks-pg psql -U postgres -d postgres

