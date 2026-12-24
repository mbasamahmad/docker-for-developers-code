#!/usr/bin/env bash
# Creating a Simple Image  (Module 6: Create Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/m06-create-images/01-hello"
docker build -t sniplink-hello .

# ---- Step 2 ----
cd "$REPO/m06-create-images/01-hello"
docker run --rm sniplink-hello

# ---- Step 3 ----
cd "$REPO/m06-create-images/01-hello"
docker run --rm sniplink-hello echo "Short links are coming soon."
