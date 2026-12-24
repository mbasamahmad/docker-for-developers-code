#!/usr/bin/env bash
# Reclaim Your Disk  (Module 12: More About Running Containers)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/sniplink"
docker system df

# ---- Step 2 ----
cd "$REPO/sniplink"
docker image prune -a --filter until=24h
docker builder prune --filter until=24h

# ---- Step 3 ----
cd "$REPO/sniplink"
docker system prune
