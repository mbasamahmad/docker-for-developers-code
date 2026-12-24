#!/usr/bin/env bash
# Dockerfile Instructions in Depth  (Module 6: Create Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/m06-create-images/06-probe"
docker build -t sniplink-probe .
docker run --rm sniplink-probe

# ---- Step 2 ----
cd "$REPO/m06-create-images/06-probe"
docker build --build-arg PROBE_VERSION=2.0.0 -t sniplink-probe:2.0.0 .
docker run --rm -e GREETING="Hi from docker run" sniplink-probe:2.0.0 one two
