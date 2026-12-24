#!/usr/bin/env bash
# Exercise Solution  (Module 6: Create Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/m06-create-images/03-slug-cli"
docker build -t sniplink-slug .
docker run --rm sniplink-slug https://example.com
docker run --rm sniplink-slug https://docs.docker.com/compose/

# ---- Step 2 ----
cd "$REPO/m06-create-images/03-slug-cli"
docker run --rm sniplink-slug
echo "exit code: $?"
