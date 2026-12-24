#!/usr/bin/env bash
# Container Management Commands  (Module 5: Use Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker run -d --name ticker debian:13-slim sh -c 'while true; do date; sleep 2; done'
docker ps

# ---- Step 2 ----
cd "$REPO"
docker ps -a

# ---- Step 3 (INTERACTIVE) ----
cd "$REPO"
docker run -it --name shell-box debian:13-slim bash
# Press Ctrl-P, then Ctrl-Q
docker ps --filter name=shell-box
docker attach shell-box

# ---- Step 4 ----
cd "$REPO"
echo "https://docs.docker.com/compose/" > urls.txt
docker cp urls.txt shell-box:/tmp/urls.txt
docker cp shell-box:/etc/os-release ./os-release

# ---- Step 5 ----
cd "$REPO"
docker rm -f ticker clock shell-box 2>/dev/null
