#!/usr/bin/env bash
# Parameters as Environment Variables  (Module 6: Create Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/m06-create-images/04-linkcheck"
docker build -t sniplink-linkcheck .
docker run --rm sniplink-linkcheck

# ---- Step 2 ----
cd "$REPO/m06-create-images/04-linkcheck"
docker run --rm -e TARGET_URL=https://docs.docker.com -e CHECK_COUNT=1 sniplink-linkcheck

# ---- Step 3 ----
cd "$REPO/m06-create-images/04-linkcheck"
printf 'TARGET_URL=https://www.educative.io\nCHECK_COUNT=2\n' > linkcheck.env
docker run --rm --env-file linkcheck.env sniplink-linkcheck
