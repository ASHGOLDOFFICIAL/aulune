default:
    @just --list

up:
    podman-compose up -d postgres rabbitmq
    podman-compose build premio kutimo metric-publisher
    podman-compose run --rm -T --no-deps premio migrate up
    podman-compose --profile tools run --rm -T --no-deps premio-provision
    podman-compose up -d

init-db:
    podman-compose up -d --wait postgres
    podman-compose exec -T postgres sh /docker-entrypoint-initdb.d/init-db.sh

migrate-kutimo:
    podman-compose run --rm -T kutimo alembic upgrade head

migrate-premio:
    podman-compose run --rm -T --no-deps premio migrate up

provision-premio:
    podman-compose --profile tools run --rm -T --no-deps premio-provision

down:
    podman-compose down

db-reset:
    podman-compose down -v

logs *args:
    podman-compose logs -f {{args}}

build *args:
    podman-compose build {{args}}

up-infra:
    podman-compose up -d postgres rabbitmq
