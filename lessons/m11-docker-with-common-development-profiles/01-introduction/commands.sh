#!/usr/bin/env bash
# Introduction  (Module 11: Docker with Common Development Profiles)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Set these for your own account before running ----
LANGUAGE="${LANGUAGE:-node}"   # java, node, php, dotnet or python

# ---- Step 1 ----
cd "$REPO/m11-profiles/${LANGUAGE}"
docker build -t sniplink-${LANGUAGE} .
docker run --rm -p 8080:8080 sniplink-${LANGUAGE}
curl "http://localhost:8080/api/slug?url=https://example.com"

# ---- Step 2 ----
cd "$REPO/m11-profiles/${LANGUAGE}"
cd my-new-service
docker init
