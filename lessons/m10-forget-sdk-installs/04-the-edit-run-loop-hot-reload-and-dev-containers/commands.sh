#!/usr/bin/env bash
# The Edit-Run Loop: Hot Reload and Dev Containers  (Module 10: Forget SDK Installs)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 (INTERACTIVE) ----
cd "$REPO"
cd sniplink
docker compose -f compose.yaml -f compose.dev.yaml up --build --watch

# ---- Step 2 ----
cd "$REPO/sniplink"
docker build --target dev -t sniplink-api:dev api
docker run --rm -p 3000:3000 \
  -v "$PWD/api/src":/app/src \
  sniplink-api:dev
