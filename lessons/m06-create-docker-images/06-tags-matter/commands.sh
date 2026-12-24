#!/usr/bin/env bash
# Tags Matter  (Module 6: Create Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/m06-create-images/03-slug-cli"
docker build -t sniplink-slug:1.0.0 .
docker tag sniplink-slug:1.0.0 sniplink-slug:1.0
docker tag sniplink-slug:1.0.0 sniplink-slug:1
docker image ls sniplink-slug

# ---- Step 2 ----
cd "$REPO/m06-create-images/03-slug-cli"
docker build -t sniplink-slug:$(git rev-parse --short HEAD) .
