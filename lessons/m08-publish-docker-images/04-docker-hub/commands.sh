#!/usr/bin/env bash
# Docker Hub  (Module 8: Publish Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Set these for your own account before running ----
DOCKERHUB_USER="${DOCKERHUB_USER:-your-docker-id}"   # your Docker Hub username
GITHUB_USER="${GITHUB_USER:-your-github-user}"   # your GitHub username

# ---- Step 1 ----
cd "$REPO/m06-create-images/03-slug-cli"
export DOCKERHUB_USER=${DOCKERHUB_USER}
read -rs DOCKERHUB_TOKEN    # paste the token, then press Enter
echo "$DOCKERHUB_TOKEN" | docker login --username "$DOCKERHUB_USER" --password-stdin

# ---- Step 2 ----
cd "$REPO/m06-create-images/03-slug-cli"
docker tag sniplink-slug:1.0.0 docker.io/$DOCKERHUB_USER/sniplink-slug:1.0.0
docker push docker.io/$DOCKERHUB_USER/sniplink-slug:1.0.0

# ---- Step 3 ----
cd "$REPO/m06-create-images/03-slug-cli"
echo "$GITHUB_TOKEN" | docker login ghcr.io --username ${GITHUB_USER} --password-stdin
docker tag sniplink-slug:1.0.0 ghcr.io/${GITHUB_USER}/sniplink-slug:1.0.0
docker push ghcr.io/${GITHUB_USER}/sniplink-slug:1.0.0
