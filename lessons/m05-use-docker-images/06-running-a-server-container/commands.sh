#!/usr/bin/env bash
# Running a Server Container  (Module 5: Use Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker run -d --name sniplink-web -p 8080:80 nginx:stable-alpine
docker ps --filter name=sniplink-web

# ---- Step 2 ----
cd "$REPO"
curl -s http://localhost:8080 | grep title

# ---- Step 3 ----
cd "$REPO"
docker logs --tail 2 sniplink-web

# ---- Step 4 ----
cd "$REPO"
docker run -d --name sniplink-cache -p 6379:6379 redis:8-alpine
docker exec sniplink-cache redis-cli PING

# ---- Step 5 ----
cd "$REPO"
docker run -d --name second-web -p 8080:80 nginx:stable-alpine

# ---- Step 6 ----
cd "$REPO"
docker rm -f sniplink-web sniplink-cache second-web
