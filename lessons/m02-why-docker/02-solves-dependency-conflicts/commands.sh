#!/usr/bin/env bash
# Solves Dependency Conflicts  (Module 2: Why Docker?)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker run --rm node:26-alpine node --version
docker run --rm node:18-alpine node --version
