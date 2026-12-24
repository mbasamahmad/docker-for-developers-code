#!/usr/bin/env bash
# Getting Inside a Running Container with docker exec  (Module 5: Use Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker run -d --name sniplink-cache redis:8-alpine

# ---- Step 2 ----
cd "$REPO"
docker exec sniplink-cache redis-cli SET link:0AQvtID https://docs.docker.com/compose/
docker exec sniplink-cache redis-cli GET link:0AQvtID

# ---- Step 3 (INTERACTIVE) ----
cd "$REPO"
docker exec -it sniplink-cache sh

# ---- Step 4 ----
cd "$REPO"
docker rm -f sniplink-cache
