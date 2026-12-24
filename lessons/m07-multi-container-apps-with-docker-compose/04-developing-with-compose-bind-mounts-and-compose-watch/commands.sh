#!/usr/bin/env bash
# Developing with Compose: Bind Mounts and compose watch  (Module 7: Multi-Container Apps with Docker Compose)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 (INTERACTIVE) ----
cd "$REPO/sniplink"
docker compose -f compose.yaml -f compose.dev.yaml up --build --watch

# ---- Step 2 ----
cd "$REPO/sniplink"
curl -s http://localhost:3000/healthz
