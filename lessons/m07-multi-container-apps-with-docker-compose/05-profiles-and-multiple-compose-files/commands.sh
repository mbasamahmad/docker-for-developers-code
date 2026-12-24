#!/usr/bin/env bash
# Profiles and Multiple Compose Files  (Module 7: Multi-Container Apps with Docker Compose)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/sniplink"
docker compose up -d                    # starts web, api, db, and cache
docker compose --profile tools up -d    # also starts adminer

# ---- Step 2 ----
cd "$REPO/sniplink"
docker compose -f compose.yaml -f compose.prod.yaml config
docker compose -f compose.yaml -f compose.prod.yaml up -d
