#!/usr/bin/env bash
# Health Checks  (Module 12: More About Running Containers)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker run -d --name edge -p 8080:8080 sniplink-edge:1.0.0
docker ps --filter name=edge

# ---- Step 2 ----
cd "$REPO"
docker inspect --format '{{json .State.Health}}' edge

# ---- Step 3 ----
cd "$REPO"
docker run -d --name cache \
  --health-cmd "redis-cli ping" \
  --health-interval 5s --health-timeout 3s --health-retries 5 \
  redis:8-alpine
