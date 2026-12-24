#!/usr/bin/env bash
# Why Compose?  (Module 7: Multi-Container Apps with Docker Compose)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker network create sniplink-private
docker volume create sniplink-db-data
docker run -d --name db --network sniplink-private \
  -e POSTGRES_USER=sniplink -e POSTGRES_DB=sniplink -e POSTGRES_PASSWORD=change-me \
  -v sniplink-db-data:/var/lib/postgresql postgres:19-alpine
docker run -d --name cache --network sniplink-private redis:8-alpine
docker build -t sniplink-api ./api
docker run -d --name api --network sniplink-private -p 3000:3000 \
  -e DATABASE_URL=postgres://sniplink:change-me@db:5432/sniplink \
  -e REDIS_URL=redis://cache:6379 sniplink-api

# ---- Step 2 ----
cd "$REPO"
docker compose version
