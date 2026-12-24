#!/usr/bin/env bash
# Restart Mode  (Module 12: More About Running Containers)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker run -d --name flaky --restart on-failure:3 debian:13-slim \
  sh -c 'echo started; sleep 2; exit 1'

# ---- Step 2 ----
cd "$REPO"
docker inspect -f '{{.RestartCount}}' flaky
docker logs flaky
docker ps -a --filter name=flaky

# ---- Step 3 ----
cd "$REPO"
docker update --restart unless-stopped flaky
docker rm -f flaky
