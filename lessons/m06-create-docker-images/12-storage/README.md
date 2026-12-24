# Storage

**Module 6: Create Docker Images** · Lesson 12 · REFRESHED

*See how the VOLUME instruction creates a new anonymous volume for each container, and use named volumes to keep data.*

**Run commands from:** `m06-create-images/07-visit-log`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m06-create-images/07-visit-log/log-visit.sh`](../../../m06-create-images/07-visit-log/log-visit.sh)
- [`m06-create-images/07-visit-log/Dockerfile`](../../../m06-create-images/07-visit-log/Dockerfile)

## Code and commands, in lesson order

**File: `m06-create-images/07-visit-log/log-visit.sh`**

```bash
#!/bin/sh
# Appends one line to /data/visits.log each time the container runs, then prints the log.
mkdir -p /data
echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) visit from $(hostname)" >> /data/visits.log
echo "visits so far: $(wc -l < /data/visits.log)"
cat /data/visits.log
```

**File: `m06-create-images/07-visit-log/Dockerfile`**

```dockerfile
FROM debian:13-slim
COPY --chmod=755 log-visit.sh /usr/local/bin/log-visit
VOLUME /data
CMD ["log-visit"]
```

**Run in a terminal**

```bash
docker build -t sniplink-visits .
docker run --rm sniplink-visits
docker run --rm sniplink-visits
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
visits so far: 1
2026-12-18T11:02:10Z visit from 3f9c1a7d2b4e
visits so far: 1
2026-12-18T11:02:12Z visit from 8d1e5b0a6c33
```

**Run in a terminal**

```bash
docker run sniplink-visits > /dev/null
docker run sniplink-visits > /dev/null
docker volume ls
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
DRIVER    VOLUME NAME
local     1b6f0c5e2d9a4c7f8e3b...
local     a94d27e1f05c3b8d6e2a...
```

**Run in a terminal**

```bash
docker run --rm -v visits:/data sniplink-visits
docker run --rm -v visits:/data sniplink-visits
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
visits so far: 1
2026-12-18T11:05:41Z visit from 51c0e9a2f7b8
visits so far: 2
2026-12-18T11:05:41Z visit from 51c0e9a2f7b8
2026-12-18T11:05:43Z visit from c27a4d90e1f6
```

**Run in a terminal**

```bash
docker volume rm visits
docker volume prune
```
