#!/usr/bin/env bash
# Creating an Image Including Files  (Module 6: Create Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/m06-create-images/02-landing-page"
docker build -t sniplink-landing .
docker run -d --name landing -p 8080:80 sniplink-landing

# ---- Step 2 ----
cd "$REPO/m06-create-images/02-landing-page"
curl -s http://localhost:8080 | grep "<h1>"

# ---- Step 3 ----
cd "$REPO/m06-create-images/02-landing-page"
docker rm -f landing
