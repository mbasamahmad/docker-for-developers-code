#!/usr/bin/env bash
# Private Registries  (Module 8: Publish Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/m06-create-images/05-slug-cli-param"
docker rm -f registry
docker volume create registry-data
docker run -d --name registry --restart unless-stopped \
  -p 5000:5000 -v registry-data:/var/lib/registry registry:3

# ---- Step 2 ----
cd "$REPO/m06-create-images/05-slug-cli-param"
docker logout
docker logout ghcr.io
