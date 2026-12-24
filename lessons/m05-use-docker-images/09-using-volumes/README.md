# Using Volumes

**Module 5: Use Docker Images** · Lesson 9 · REFRESHED

*Keep container data across container replacements with named volumes, bind mounts, and tmpfs mounts.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker volume create links-data
docker run -d --name sniplink-db \
  -e POSTGRES_PASSWORD=devpass \
  -e POSTGRES_USER=sniplink \
  -v links-data:/var/lib/postgresql \
  postgres:18-alpine
```

**Run in a terminal**

```bash
docker exec sniplink-db psql -U sniplink -c \
  "CREATE TABLE links (code VARCHAR(9) PRIMARY KEY, url TEXT NOT NULL);"
docker exec sniplink-db psql -U sniplink -c \
  "INSERT INTO links VALUES ('0AQvtID', 'https://docs.docker.com/compose/');"
```

**Run in a terminal**

```bash
docker rm -f sniplink-db
docker run -d --name sniplink-db-2 \
  -e POSTGRES_PASSWORD=devpass \
  -e POSTGRES_USER=sniplink \
  -v links-data:/var/lib/postgresql \
  postgres:18-alpine
docker exec sniplink-db-2 psql -U sniplink -c "SELECT * FROM links;"
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
  code   |               url
---------+----------------------------------
 0AQvtID | https://docs.docker.com/compose/
(1 row)
```

**Run in a terminal**

```bash
mkdir -p site
echo "<h1>SnipLink is coming</h1>" > site/index.html
docker run -d --name landing -p 8080:80 \
  -v "$PWD/site:/usr/share/nginx/html:ro" nginx:stable-alpine
curl -s http://localhost:8080
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
<h1>SnipLink is coming</h1>
```

**Run in a terminal**

```bash
docker run --rm --tmpfs /tmp/cache:size=16m debian:13-slim df -h /tmp/cache
```

**Run in a terminal**

```bash
docker run --rm \
  --mount type=volume,source=links-data,target=/var/lib/postgresql \
  --mount type=bind,source="$PWD/site",target=/srv/site,readonly \
  --mount type=tmpfs,target=/tmp/cache \
  debian:13-slim ls /var/lib/postgresql /srv/site
```

**Run in a terminal**

```bash
docker rm -f sniplink-db-2 landing
docker volume rm links-data
```
