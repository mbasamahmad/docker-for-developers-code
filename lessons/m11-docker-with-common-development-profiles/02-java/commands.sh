#!/usr/bin/env bash
# Java  (Module 11: Docker with Common Development Profiles)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/m11-profiles/java"
docker build -t sniplink-java .
docker run --rm -p 8080:8080 sniplink-java

# ---- Step 2 ----
cd "$REPO/m11-profiles/java"
curl "http://localhost:8080/api/slug?url=https://docs.docker.com/compose/"
