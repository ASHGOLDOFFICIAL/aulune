default:
    @just --list

up:
    podman-compose up -d

init-db:
    podman-compose up -d postgres
    timeout 30 podman-compose exec -T postgres sh -c 'until pg_isready -h 127.0.0.1 -q; do sleep 1; done'
    podman-compose exec -T postgres sh /docker-entrypoint-initdb.d/init-db.sh

migrate-kutimo:
    podman-compose run --rm -T kutimo alembic upgrade head

down:
    podman-compose down

db-reset:
    podman-compose down -v

logs *args:
    podman-compose logs -f {{args}}

build *args:
    podman-compose build {{args}}