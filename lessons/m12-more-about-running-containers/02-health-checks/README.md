# Health Checks

**Module 12: More About Running Containers** · Lesson 2 · NEW LESSON

*Teach Docker how to tell whether the app inside a container is actually working.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Dockerfile snippet**

```dockerfile
HEALTHCHECK --interval=15s --timeout=3s --start-period=10s --retries=3 \
  CMD ["node", "-e", "fetch('http://127.0.0.1:3000/healthz').then(r => process.exit(r.ok ? 0 : 1)).catch(() => process.exit(1))"]
```

**Dockerfile snippet**

```dockerfile
HEALTHCHECK --interval=10s --timeout=2s CMD ["/sniplink-edge", "-healthcheck"]
```

**Run in a terminal**

```bash
docker run -d --name edge -p 8080:8080 sniplink-edge:1.0.0
docker ps --filter name=edge
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
CONTAINER ID   IMAGE                 COMMAND            CREATED         STATUS                   PORTS                    NAMES
8d2f61c0a4e1   sniplink-edge:1.0.0   "/sniplink-edge"   12 seconds ago  Up 11 seconds (healthy)  0.0.0.0:8080->8080/tcp   edge
```

**Run in a terminal**

```bash
docker inspect --format '{{json .State.Health}}' edge
```

**Run in a terminal**

```bash
docker run -d --name cache \
  --health-cmd "redis-cli ping" \
  --health-interval 5s --health-timeout 3s --health-retries 5 \
  redis:8-alpine
```

**YAML snippet**

```yaml
  db:
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U sniplink -d sniplink"]
      interval: 5s
      timeout: 3s
      retries: 10
  api:
    depends_on:
      db:
        condition: service_healthy
```
