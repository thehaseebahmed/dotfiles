#!/bin/bash
# Runs once, on first init of an empty data directory (docker-entrypoint-initdb.d).
# Creates the role + database Hindsight expects. HINDSIGHT_DB_PASSWORD comes from .env.
set -euo pipefail
if [ -z "${HINDSIGHT_DB_PASSWORD:-}" ]; then
  echo "init-hindsight: HINDSIGHT_DB_PASSWORD not set, skipping"
  exit 0
fi
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname postgres \
  -v pw="$HINDSIGHT_DB_PASSWORD" <<'SQL'
CREATE ROLE hindsight LOGIN PASSWORD :'pw';
CREATE DATABASE hindsight OWNER hindsight;
SQL
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname hindsight \
  -c 'CREATE EXTENSION IF NOT EXISTS vector'
