#!/usr/bin/env bash
# Handling Secrets  (Module 9: Secure Your Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO/m09-secure-images"
docker build --build-arg RELEASE_TOKEN=s3cr3t -t leaky .
docker history --no-trunc leaky
docker inspect --format '{{.Config.Env}}' leaky

# ---- Step 2 ----
cd "$REPO"
cd m09-secure-images/build-secret
export RELEASE_TOKEN=my-demo-token
docker build --secret id=release_token,env=RELEASE_TOKEN -t build-secret-demo .
docker history --no-trunc build-secret-demo | grep -c my-demo-token

# ---- Step 3 ----
cd "$REPO"
cd m09-secure-images/compose-secrets
./make-secrets.sh
docker compose up --build -d
curl localhost:3000/healthz
