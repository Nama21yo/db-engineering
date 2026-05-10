#!/usr/bin/env bash
set -euo pipefail

# World connection defaults
WORLD_HOST="${WORLD_HOST:-world-pg}"
WORLD_PORT="${WORLD_PORT:-5432}"
WORLD_DB="${WORLD_DB:-world-db}"
WORLD_USER="${WORLD_USER:-world}"
WORLD_PASSWORD="${WORLD_PASSWORD:-world123}"

# AdventureWorks connection defaults
AW_HOST="${AW_HOST:-adventureworks-pg}"
AW_PORT="${AW_PORT:-5432}"
AW_DB="${AW_DB:-postgres}"
AW_USER="${AW_USER:-postgres}"
AW_PASSWORD="${AW_PASSWORD:-}"

run_world_task() {
  local file="$1"
  echo "Running ${file} on world..."
  PGPASSWORD="${WORLD_PASSWORD}" psql \
    "host=${WORLD_HOST} port=${WORLD_PORT} dbname=${WORLD_DB} user=${WORLD_USER} sslmode=disable" \
    -v ON_ERROR_STOP=1 \
    -f "${file}"
}

run_aw_task() {
  local file="$1"
  echo "Running ${file} on AdventureWorks..."
  if [[ -n "${AW_PASSWORD}" ]]; then
    PGPASSWORD="${AW_PASSWORD}" psql \
      "host=${AW_HOST} port=${AW_PORT} dbname=${AW_DB} user=${AW_USER} sslmode=disable" \
      -v ON_ERROR_STOP=1 \
      -f "${file}"
  else
    psql \
      "host=${AW_HOST} port=${AW_PORT} dbname=${AW_DB} user=${AW_USER} sslmode=disable" \
      -v ON_ERROR_STOP=1 \
      -f "${file}"
  fi
}

run_world_task task1.sql
run_world_task task2.sql
run_world_task task3.sql
run_world_task task4.sql

run_aw_task task5.sql
run_aw_task task6.sql
run_aw_task task7.sql
run_aw_task task8.sql
run_aw_task task9.sql

echo "All task queries executed successfully."

