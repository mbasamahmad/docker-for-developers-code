#!/usr/bin/env bash
# Exercise: Add a Web Front End to SnipLink  (Module 7: Multi-Container Apps with Docker Compose)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/sniplink"
docker compose up -d --build
curl -s -X POST http://localhost:8080/api/links \
  -H "Content-Type: application/json" \
  -d '{"url": "https://docs.docker.com/compose/"}'
curl -i http://localhost:8080/r/0AQvtID
