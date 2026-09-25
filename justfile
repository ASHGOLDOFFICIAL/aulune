default:
    @just --list

up:
    podman-compose up -d

down:
    podman-compose down

db-reset:
    podman-compose down -v

logs *args:
    podman-compose logs -f {{args}}

build *args:
    podman-compose build {{args}}