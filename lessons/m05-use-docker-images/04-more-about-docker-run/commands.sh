#!/usr/bin/env bash
# More About Docker Run  (Module 5: Use Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker run -d --name landing -p 8080:80 nginx:stable-alpine
curl -s http://localhost:8080 | head -n 4

# ---- Step 2 ----
cd "$REPO"
docker run --rm --env-file sniplink.env -e SLUG_LENGTH=6 debian:13-slim env

# ---- Step 3 ----
cd "$REPO"
docker run --rm -w /usr/share debian:13-slim pwd

# ---- Step 4 (INTERACTIVE) ----
cd "$REPO"
docker run --rm -it --entrypoint sh nginx:stable-alpine

# ---- Step 5 ----
cd "$REPO"
docker run --rm --pull always debian:13-slim cat /etc/debian_version

# ---- Step 6 ----
cd "$REPO"
docker run --rm --platform linux/arm64 debian:13-slim uname -m

# ---- Step 7 ----
cd "$REPO"
docker rm -f landing
