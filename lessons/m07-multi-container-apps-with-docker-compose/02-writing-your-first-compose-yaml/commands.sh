#!/usr/bin/env bash
# Writing Your First compose.yaml  (Module 7: Multi-Container Apps with Docker Compose)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/sniplink"
docker compose up -d --build
docker compose ps

# ---- Step 2 ----
cd "$REPO/sniplink"
curl -s -X POST http://localhost:3000/api/links \
  -H "Content-Type: application/json" \
  -d '{"url": "https://docs.docker.com/compose/"}'

# ---- Step 3 ----
cd "$REPO/sniplink"
docker compose exec db psql -U sniplink -c "select * from links;"
