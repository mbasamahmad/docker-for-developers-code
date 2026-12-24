#!/usr/bin/env bash
# Size Matters  (Module 8: Publish Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker build -t sniplink-qr:before m08-publish-images/size-matters/before
docker build -t sniplink-qr:after  m08-publish-images/size-matters/after
docker image ls sniplink-qr
docker run --rm sniplink-qr:after "http://localhost:8080/r/0AQvtID"
