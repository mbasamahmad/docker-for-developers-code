#!/usr/bin/env bash
# Run as a Non-Root User  (Module 9: Secure Your Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/sniplink/api"
docker run --rm debian:13-slim id

# ---- Step 2 ----
cd "$REPO"
docker build --target prod -t sniplink-api:1.0.0 sniplink/api
cp sniplink/.env.example sniplink/.env
docker compose -f sniplink/compose.yaml up -d
docker compose -f sniplink/compose.yaml exec api id

# ---- Step 3 ----
cd "$REPO/sniplink/api"
docker run --rm --user 1000:1000 debian:13-slim id

# ---- Step 4 ----
cd "$REPO/sniplink/api"
docker run --rm --user 1000:1000 \
  --read-only --tmpfs /tmp \
  --cap-drop ALL --security-opt no-new-privileges \
  sniplink-slug https://example.com
