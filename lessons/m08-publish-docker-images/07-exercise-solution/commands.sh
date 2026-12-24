#!/usr/bin/env bash
# Exercise Solution  (Module 8: Publish Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker start registry 2>/dev/null || docker run -d --name registry -p 5000:5000 registry:3
cd m06-create-images/05-slug-cli-param
docker build -t localhost:5000/sniplink-slug:2.0.0 .
docker push localhost:5000/sniplink-slug:2.0.0
curl -s http://localhost:5000/v2/sniplink-slug/tags/list

# ---- Step 2 ----
cd "$REPO/m06-create-images/05-slug-cli-param"
docker image rm localhost:5000/sniplink-slug:2.0.0
docker image ls localhost:5000/sniplink-slug

# ---- Step 3 ----
cd "$REPO/m06-create-images/05-slug-cli-param"
docker run --rm -e SLUG_LENGTH=9 localhost:5000/sniplink-slug:2.0.0 https://example.com
