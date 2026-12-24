#!/usr/bin/env bash
# Exercise Solution  (Module 5: Use Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker run -d --name sniplink-adminer -p 8080:8080 adminer:5

# ---- Step 2 ----
cd "$REPO"
docker ps --filter name=sniplink-adminer --format '{{.Names}} {{.Status}} {{.Ports}}'

# ---- Step 3 ----
cd "$REPO"
curl -s -o /dev/null -w "%{http_code}\n" http://localhost:8080

# ---- Step 4 ----
cd "$REPO"
docker logs --tail 3 sniplink-adminer

# ---- Step 5 ----
cd "$REPO"
docker rm -f sniplink-adminer
