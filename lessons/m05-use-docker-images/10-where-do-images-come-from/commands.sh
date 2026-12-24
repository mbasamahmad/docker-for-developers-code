#!/usr/bin/env bash
# Where Do Images Come From?  (Module 5: Use Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker pull redis:8-alpine
docker image ls

# ---- Step 2 ----
cd "$REPO"
docker search --filter is-official=true redis
