#!/usr/bin/env bash
# BuildKit, Cache Mounts, and Multi-Platform Images  (Module 8: Publish Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker build -f m08-publish-images/buildkit/Dockerfile -t sniplink-node:dev m11-profiles/node

# ---- Step 2 ----
cd "$REPO/m08-publish-images/buildkit"
docker buildx ls

# ---- Step 3 ----
cd "$REPO/m08-publish-images/buildkit"
docker buildx create --name sniplink-builder --driver docker-container --use
docker buildx inspect --bootstrap

# ---- Step 4 ----
cd "$REPO"
docker buildx build \
  --platform linux/amd64,linux/arm64 \
  -t localhost:5000/sniplink-slug:2.1.0 \
  --push \
  m06-create-images/05-slug-cli-param

# ---- Step 5 ----
cd "$REPO/m08-publish-images/buildkit"
docker buildx imagetools inspect localhost:5000/sniplink-slug:2.1.0
