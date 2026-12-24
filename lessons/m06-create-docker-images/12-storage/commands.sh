#!/usr/bin/env bash
# Storage  (Module 6: Create Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/m06-create-images/07-visit-log"
docker build -t sniplink-visits .
docker run --rm sniplink-visits
docker run --rm sniplink-visits

# ---- Step 2 ----
cd "$REPO/m06-create-images/07-visit-log"
docker run sniplink-visits > /dev/null
docker run sniplink-visits > /dev/null
docker volume ls

# ---- Step 3 ----
cd "$REPO/m06-create-images/07-visit-log"
docker run --rm -v visits:/data sniplink-visits
docker run --rm -v visits:/data sniplink-visits

# ---- Step 4 ----
cd "$REPO/m06-create-images/07-visit-log"
docker volume rm visits
docker volume prune
