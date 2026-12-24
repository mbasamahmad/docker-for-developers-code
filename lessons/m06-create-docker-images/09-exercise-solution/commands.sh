#!/usr/bin/env bash
# Exercise Solution  (Module 6: Create Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/m06-create-images/05-slug-cli-param"
docker build -t sniplink-slug:param .
docker run --rm -e SLUG_LENGTH=9 sniplink-slug:param https://example.com
docker run --rm -e SLUG_LENGTH=12 sniplink-slug:param https://example.com
echo "exit code: $?"

# ---- Step 2 ----
cd "$REPO/m06-create-images/05-slug-cli-param"
docker image inspect --format '{{json .Config.Env}}' sniplink-slug:param
