#!/usr/bin/env bash
# Building Rationally: Easy CI  (Module 10: Forget SDK Installs)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Set these for your own account before running ----
GITHUB_USER="${GITHUB_USER:-your-github-user}"   # your GitHub username

# ---- Step 1 ----
cd "$REPO"
cd m10-forget-sdk-installs/sniplink-edge
docker build --target test .

# ---- Step 2 ----
cd "$REPO/.github/workflows"
docker pull ghcr.io/${GITHUB_USER}/sniplink-edge:latest
