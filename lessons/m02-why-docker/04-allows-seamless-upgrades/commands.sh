#!/usr/bin/env bash
# Allows Seamless Upgrades  (Module 2: Why Docker?)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker pull ghcr.io/mian-basam/sniplink-api:1.1.0
docker stop sniplink-api && docker rm sniplink-api
docker run -d --name sniplink-api -p 3000:3000 ghcr.io/mian-basam/sniplink-api:1.1.0
