#!/usr/bin/env bash
# One Tool to Rule Them All  (Module 10: Forget SDK Installs)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
cd m10-forget-sdk-installs/sniplink-edge
docker run --rm -v "$PWD":/src -w /src golang:1.27-alpine go test ./...

# ---- Step 2 ----
cd "$REPO"
docker run --rm node:24-alpine node --version
docker run --rm python:3.14-slim python -c "import sys; print(sys.version)"
docker run --rm -v "$PWD":/src -w /src golang:1.27-alpine go vet ./...

# ---- Step 3 ----
cd "$REPO"
docker run --rm -v "$PWD":/src -w /src golang:1.27-alpine go build ./...
