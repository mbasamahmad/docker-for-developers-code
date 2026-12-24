#!/usr/bin/env bash
# Rootless Docker and Docker Desktop Alternatives  (Module 3: Get Docker up and Running)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
sudo apt-get install -y uidmap
dockerd-rootless-setuptool.sh install
docker context use rootless
docker run --rm hello-world

# ---- Step 2 ----
cd "$REPO"
docker context ls
docker context use default
