#!/usr/bin/env bash
# Troubleshooting Common Errors  (Module 12: More About Running Containers)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/sniplink/api"
docker buildx build --platform linux/amd64,linux/arm64 -t ghcr.io/mian-basam/sniplink-api:1.0.0 --push .

# ---- Step 2 ----
cd "$REPO/sniplink/api"
docker run --rm --user "$(id -u):$(id -g)" -v "$PWD/data:/data" debian:13-slim touch /data/ok

# ---- Step 3 ----
cd "$REPO/sniplink/api"
docker network create sniplink-net
docker run -d --name cache --network sniplink-net redis:8-alpine
docker run --rm --network sniplink-net redis:8-alpine redis-cli -h cache ping
