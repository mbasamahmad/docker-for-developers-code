#!/usr/bin/env bash
# Scanning Images and SBOMs with Docker Scout and Trivy  (Module 9: Secure Your Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker scout quickview sniplink-api:1.0.0

# ---- Step 2 ----
cd "$REPO"
docker scout cves sniplink-api:1.0.0
docker scout cves --only-severity critical,high sniplink-api:1.0.0

# ---- Step 3 ----
cd "$REPO"
docker run --rm -v /var/run/docker.sock:/var/run/docker.sock \
  aquasec/trivy:latest image --severity HIGH,CRITICAL sniplink-api:1.0.0

# ---- Step 4 ----
cd "$REPO"
docker buildx build --sbom=true --provenance=mode=max \
  -t ghcr.io/mian-basam/sniplink-api:1.0.0 --push sniplink/api

# ---- Step 5 ----
cd "$REPO"
docker scout sbom --format list sniplink-api:1.0.0
