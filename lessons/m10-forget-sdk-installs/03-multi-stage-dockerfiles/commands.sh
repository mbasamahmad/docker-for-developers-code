#!/usr/bin/env bash
# Multi-Stage Dockerfiles  (Module 10: Forget SDK Installs)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/m10-forget-sdk-installs/sniplink-edge"
docker build -t sniplink-edge:1.0.0 .
docker run -d --name edge -p 8080:8080 sniplink-edge:1.0.0
curl "localhost:8080/api/slug?url=https://example.com&length=9"

# ---- Step 2 ----
cd "$REPO/m10-forget-sdk-installs/sniplink-edge"
docker build --target build -t sniplink-edge:build .
docker image ls sniplink-edge
