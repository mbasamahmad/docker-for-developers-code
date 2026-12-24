#!/usr/bin/env bash
# Exercise: Enable an Image to Be Parameterized  (Module 6: Create Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/m06-create-images/05-slug-cli-param"
docker build -t sniplink-slug:param .
docker run --rm sniplink-slug:param https://example.com
docker run --rm -e SLUG_LENGTH=4 sniplink-slug:param https://example.com
docker run --rm -e SLUG_LENGTH=12 sniplink-slug:param https://example.com
