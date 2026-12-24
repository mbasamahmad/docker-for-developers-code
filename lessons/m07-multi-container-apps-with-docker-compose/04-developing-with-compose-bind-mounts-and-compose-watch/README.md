# Developing with Compose: Bind Mounts and compose watch

**Module 7: Multi-Container Apps with Docker Compose** · Lesson 4 · NEW LESSON

*Edit SnipLink's code and see the change in the running container within a second.*

**Run commands from:** `sniplink`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`sniplink/compose.dev.yaml`](../../../sniplink/compose.dev.yaml)

## Code and commands, in lesson order

**YAML snippet**

```yaml
  api:
    develop:
      watch:
        - action: sync
          path: ./api/src
          target: /app/src
        - action: rebuild
          path: ./api/package.json
```

**File: `sniplink/compose.dev.yaml`**

```yaml
# Development overrides: run the api's dev target with file watching.
# Use with: docker compose -f compose.yaml -f compose.dev.yaml up --watch
services:
  api:
    build:
      target: dev
    environment:
      NODE_ENV: development
    ports:
      - "3000:3000"
```

**Run in a terminal (interactive or keeps running: use its own terminal, stop with Ctrl-C)**

```bash
docker compose -f compose.yaml -f compose.dev.yaml up --build --watch
```

**Run in a terminal**

```bash
curl -s http://localhost:3000/healthz
```

**Expected output (IDs, sizes and times will differ on your machine)**

```json
{"status":"ok","mode":"dev"}
```
