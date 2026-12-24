# Do-It-Yourself: Post-Mortem Inspection

**Module 5: Use Docker Images** · Lesson 3 · REFRESHED

*Investigate a container that failed by reading its logs, exit code, and changed files.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker run --name broken-worker debian:13-slim sh -c '
  echo "worker starting"
  echo "processing link 0AQvtID" > /tmp/last-job.txt
  echo "loaded 3 links"
  echo "ERROR: DATABASE_URL is not set" >&2
  exit 3
'
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
worker starting
loaded 3 links
ERROR: DATABASE_URL is not set
```

**Run in a terminal**

```bash
docker logs broken-worker
docker logs --tail 1 broken-worker
docker logs --timestamps broken-worker
```

**Run in a terminal**

```bash
docker logs --since 10m --until 1m broken-worker
```

**Run in a terminal**

```bash
docker inspect --format '{{.State.ExitCode}}' broken-worker
docker inspect --format '{{.State.Status}} at {{.State.FinishedAt}}' broken-worker
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
3
exited at 2026-12-18T10:52:11.4071834Z
```

**Run in a terminal**

```bash
docker diff broken-worker
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
C /tmp
A /tmp/last-job.txt
```

**Run in a terminal**

```bash
docker cp broken-worker:/tmp/last-job.txt .
cat last-job.txt
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
processing link 0AQvtID
```

**Run in a terminal**

```bash
docker rm broken-worker
```
