# Monitoring

**Module 12: More About Running Containers** · Lesson 3 · REFRESHED

*Watch what your containers use and log, and set limits so one container cannot starve the others.*

**Run commands from:** `sniplink`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`sniplink/compose.prod.yaml`](../../../sniplink/compose.prod.yaml)

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker stats --no-stream
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
CONTAINER ID   NAME              CPU %   MEM USAGE / LIMIT   MEM %   NET I/O          BLOCK I/O     PIDS
a1b2c3d4e5f6   sniplink-api-1    0.42%   48.1MiB / 256MiB    18.79%  1.2MB / 950kB    0B / 0B       11
b2c3d4e5f6a7   sniplink-db-1     0.05%   38.6MiB / 7.6GiB    0.50%   880kB / 1.1MB    4.1MB / 12MB  7
```

**Run in a terminal**

```bash
docker run -d --name api-limited --memory 256m --cpus 0.5 sniplink-api:1.0.0
```

**Run in a terminal**

```bash
docker inspect -f '{{.State.ExitCode}} {{.State.OOMKilled}}' api-limited
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
137 true
```

**Run in a terminal**

```bash
docker logs --since 10m --tail 50 -f sniplink-api-1
```

**JSON snippet**

```json
{
  "log-driver": "json-file",
  "log-opts": {
    "max-size": "10m",
    "max-file": "3"
  }
}
```

**File: `sniplink/compose.prod.yaml`**

```yaml
# Production overrides: use published images, cap resources, rotate logs.
# Use with: docker compose -f compose.yaml -f compose.prod.yaml up -d
services:
  web:
    image: ghcr.io/mian-basam/sniplink-web:${SNIPLINK_VERSION:-1.0.0}
  api:
    image: ghcr.io/mian-basam/sniplink-api:${SNIPLINK_VERSION:-1.0.0}
    deploy:
      resources:
        limits:
          cpus: "0.50"
          memory: 256M
    logging:
      driver: json-file
      options:
        max-size: "10m"
        max-file: "3"
```
