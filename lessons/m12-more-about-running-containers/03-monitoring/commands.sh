#!/usr/bin/env bash
# Monitoring  (Module 12: More About Running Containers)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/sniplink"
docker stats --no-stream

# ---- Step 2 ----
cd "$REPO/sniplink"
docker run -d --name api-limited --memory 256m --cpus 0.5 sniplink-api:1.0.0

# ---- Step 3 ----
cd "$REPO/sniplink"
docker inspect -f '{{.State.ExitCode}} {{.State.OOMKilled}}' api-limited

# ---- Step 4 ----
cd "$REPO/sniplink"
docker logs --since 10m --tail 50 -f sniplink-api-1
