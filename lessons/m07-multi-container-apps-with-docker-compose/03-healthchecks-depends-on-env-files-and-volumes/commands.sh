#!/usr/bin/env bash
# Healthchecks, depends_on, Env Files, and Volumes  (Module 7: Multi-Container Apps with Docker Compose)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/sniplink"
cp .env.example .env
docker compose config | grep POSTGRES_PASSWORD

# ---- Step 2 ----
cd "$REPO/sniplink"
docker compose up -d --build
docker compose ps

# ---- Step 3 ----
cd "$REPO/sniplink"
docker compose down      # removes containers and networks, keeps db-data
docker compose up -d
docker compose exec db psql -U sniplink -c "select code, url from links;"
docker compose down -v   # also removes named volumes: the data is gone
