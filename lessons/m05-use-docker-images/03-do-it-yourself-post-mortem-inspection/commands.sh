#!/usr/bin/env bash
# Do-It-Yourself: Post-Mortem Inspection  (Module 5: Use Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker run --name broken-worker debian:13-slim sh -c '
  echo "worker starting"
  echo "processing link 0AQvtID" > /tmp/last-job.txt
  echo "loaded 3 links"
  echo "ERROR: DATABASE_URL is not set" >&2
  exit 3
'

# ---- Step 2 ----
cd "$REPO"
docker logs broken-worker
docker logs --tail 1 broken-worker
docker logs --timestamps broken-worker

# ---- Step 3 ----
cd "$REPO"
docker logs --since 10m --until 1m broken-worker

# ---- Step 4 ----
cd "$REPO"
docker inspect --format '{{.State.ExitCode}}' broken-worker
docker inspect --format '{{.State.Status}} at {{.State.FinishedAt}}' broken-worker

# ---- Step 5 ----
cd "$REPO"
docker diff broken-worker

# ---- Step 6 ----
cd "$REPO"
docker cp broken-worker:/tmp/last-job.txt .
cat last-job.txt

# ---- Step 7 ----
cd "$REPO"
docker rm broken-worker
