# Run as a Non-Root User

**Module 9: Secure Your Images** · Lesson 1 · NEW LESSON

*Run SnipLink's containers as an unprivileged user and lock down what a container can do.*

**Run commands from:** `sniplink/api`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`sniplink/api/Dockerfile`](../../../sniplink/api/Dockerfile)

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker run --rm debian:13-slim id
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
uid=0(root) gid=0(root) groups=0(root)
```

**File: `sniplink/api/Dockerfile`**

```dockerfile
# syntax=docker/dockerfile:1

# ---- base: shared by the dev and prod targets ----
FROM node:26-alpine AS base
WORKDIR /app
COPY package.json package-lock.json ./

# ---- dev: all dependencies, restarts on file changes ----
FROM base AS dev
ENV NODE_ENV=development
RUN --mount=type=cache,target=/root/.npm npm ci
COPY src ./src
USER node
EXPOSE 3000
CMD ["node", "--watch", "src/server.js"]

# ---- prod: runtime dependencies only, runs as the node user ----
FROM base AS prod
ENV NODE_ENV=production
RUN --mount=type=cache,target=/root/.npm npm ci --omit=dev
COPY src ./src
USER node
EXPOSE 3000
HEALTHCHECK --interval=15s --timeout=3s --start-period=10s --retries=3 \
  CMD ["node", "-e", "fetch('http://127.0.0.1:3000/healthz').then(r => process.exit(r.ok ? 0 : 1)).catch(() => process.exit(1))"]
CMD ["node", "src/server.js"]
```

**Run in a terminal**

```bash
docker build --target prod -t sniplink-api:1.0.0 sniplink/api
cp sniplink/.env.example sniplink/.env
docker compose -f sniplink/compose.yaml up -d
docker compose -f sniplink/compose.yaml exec api id
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
uid=1000(node) gid=1000(node) groups=1000(node)
```

**Dockerfile snippet**

```dockerfile
COPY --chown=node:node uploads/ ./uploads/
```

**Run in a terminal**

```bash
docker run --rm --user 1000:1000 debian:13-slim id
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
uid=1000 gid=1000 groups=1000
```

**Run in a terminal**

```bash
docker run --rm --user 1000:1000 \
  --read-only --tmpfs /tmp \
  --cap-drop ALL --security-opt no-new-privileges \
  sniplink-slug https://example.com
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
https://example.com -> 0d8VzSQ
```
