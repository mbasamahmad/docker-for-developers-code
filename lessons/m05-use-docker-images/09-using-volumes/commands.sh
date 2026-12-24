#!/usr/bin/env bash
# Using Volumes  (Module 5: Use Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker volume create links-data
docker run -d --name sniplink-db \
  -e POSTGRES_PASSWORD=devpass \
  -e POSTGRES_USER=sniplink \
  -v links-data:/var/lib/postgresql \
  postgres:19-alpine

# ---- Step 2 ----
cd "$REPO"
docker exec sniplink-db psql -U sniplink -c \
  "CREATE TABLE links (code VARCHAR(9) PRIMARY KEY, url TEXT NOT NULL);"
docker exec sniplink-db psql -U sniplink -c \
  "INSERT INTO links VALUES ('0AQvtID', 'https://docs.docker.com/compose/');"

# ---- Step 3 ----
cd "$REPO"
docker rm -f sniplink-db
docker run -d --name sniplink-db-2 \
  -e POSTGRES_PASSWORD=devpass \
  -e POSTGRES_USER=sniplink \
  -v links-data:/var/lib/postgresql \
  postgres:19-alpine
docker exec sniplink-db-2 psql -U sniplink -c "SELECT * FROM links;"

# ---- Step 4 ----
cd "$REPO"
mkdir -p site
echo "<h1>SnipLink is coming</h1>" > site/index.html
docker run -d --name landing -p 8080:80 \
  -v "$PWD/site:/usr/share/nginx/html:ro" nginx:stable-alpine
curl -s http://localhost:8080

# ---- Step 5 ----
cd "$REPO"
docker run --rm --tmpfs /tmp/cache:size=16m debian:13-slim df -h /tmp/cache

# ---- Step 6 ----
cd "$REPO"
docker run --rm \
  --mount type=volume,source=links-data,target=/var/lib/postgresql \
  --mount type=bind,source="$PWD/site",target=/srv/site,readonly \
  --mount type=tmpfs,target=/tmp/cache \
  debian:13-slim ls /var/lib/postgresql /srv/site

# ---- Step 7 ----
cd "$REPO"
docker rm -f sniplink-db-2 landing
docker volume rm links-data
