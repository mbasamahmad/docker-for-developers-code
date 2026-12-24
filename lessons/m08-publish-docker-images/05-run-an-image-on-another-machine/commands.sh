#!/usr/bin/env bash
# Run an Image on Another Machine  (Module 8: Publish Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Set these for your own account before running ----
DOCKERHUB_USER="${DOCKERHUB_USER:-your-docker-id}"   # your Docker Hub username
IMAGE_DIGEST="${IMAGE_DIGEST:-paste-the-digest-printed-by-docker-push}"

# ---- Step 1 ----
cd "$REPO/m06-create-images/03-slug-cli"
docker run --rm docker.io/${DOCKERHUB_USER}/sniplink-slug:1.0.0 https://docs.docker.com/compose/

# ---- Step 2 ----
cd "$REPO/m06-create-images/03-slug-cli"
docker image inspect --format '{{index .RepoDigests 0}}' ${DOCKERHUB_USER}/sniplink-slug:1.0.0
docker pull ${DOCKERHUB_USER}/sniplink-slug@sha256:${IMAGE_DIGEST}

# ---- Step 3 ----
cd "$REPO/m06-create-images/03-slug-cli"
docker pull --platform linux/arm64 ${DOCKERHUB_USER}/sniplink-slug:1.0.0
