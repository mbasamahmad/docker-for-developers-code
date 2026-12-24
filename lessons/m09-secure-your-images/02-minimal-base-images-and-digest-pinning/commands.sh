#!/usr/bin/env bash
# Minimal Base Images and Digest Pinning  (Module 9: Secure Your Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/sniplink/api"
docker buildx imagetools inspect node:26-alpine
