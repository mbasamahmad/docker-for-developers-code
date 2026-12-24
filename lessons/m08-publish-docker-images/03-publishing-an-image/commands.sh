#!/usr/bin/env bash
# Publishing an Image  (Module 8: Publish Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
cd m06-create-images/03-slug-cli
docker build -t sniplink-slug:1.0.0 .
docker run --rm sniplink-slug:1.0.0 https://example.com

# ---- Step 2 ----
cd "$REPO/m06-create-images/03-slug-cli"
docker run -d --name registry -p 5000:5000 registry:3

# ---- Step 3 ----
cd "$REPO/m06-create-images/03-slug-cli"
docker tag sniplink-slug:1.0.0 localhost:5000/sniplink-slug:1.0.0
docker push localhost:5000/sniplink-slug:1.0.0

# ---- Step 4 ----
cd "$REPO/m06-create-images/03-slug-cli"
curl -s http://localhost:5000/v2/_catalog
curl -s http://localhost:5000/v2/sniplink-slug/tags/list

# ---- Step 5 ----
cd "$REPO/m06-create-images/03-slug-cli"
docker tag sniplink-slug:1.0.0 localhost:5000/sniplink-slug:1.0
docker push localhost:5000/sniplink-slug:1.0
