#!/usr/bin/env bash
# Levanta Postgres (Docker) y arranca el backend en modo desarrollo.
# Uso: ./scripts/dev-backend.sh   (desde cualquier carpeta)
set -euo pipefail

cd "$(dirname "$0")/.."

if [[ ! -f .env ]]; then
  echo "Falta el archivo .env. Creálo con: cp .env.example .env" >&2
  exit 1
fi

set -a
source .env
set +a

export SPRING_DATASOURCE_URL="jdbc:postgresql://localhost:5432/${POSTGRES_DB}"
export SPRING_DATASOURCE_USERNAME="${POSTGRES_USER}"
export SPRING_DATASOURCE_PASSWORD="${POSTGRES_PASSWORD}"

echo "Levantando Postgres..."
docker compose up -d --wait postgres

echo "Arrancando el backend en http://localhost:8080/api ..."
cd backend
./mvnw spring-boot:run