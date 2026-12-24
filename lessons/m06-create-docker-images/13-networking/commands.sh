#!/usr/bin/env bash
# Networking  (Module 6: Create Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker network create sniplink-net
docker run -d --name cache --network sniplink-net redis:8-alpine

# ---- Step 2 ----
cd "$REPO"
docker run --rm --network sniplink-net redis:8-alpine redis-cli -h cache ping

# ---- Step 3 ----
cd "$REPO"
docker run -d --name cache-dev --network sniplink-net -p 127.0.0.1:6379:6379 redis:8-alpine

# ---- Step 4 ----
cd "$REPO"
docker rm -f cache cache-dev
docker network rm sniplink-net
