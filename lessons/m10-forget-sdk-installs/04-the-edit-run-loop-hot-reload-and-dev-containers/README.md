# The Edit-Run Loop: Hot Reload and Dev Containers

**Module 10: Forget SDK Installs** · Lesson 4 · NEW LESSON

*Edit code on your machine and see the change in a running container within seconds.*

**Run commands from:** `sniplink`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`sniplink/compose.dev.yaml`](../../../sniplink/compose.dev.yaml)
- [`sniplink/.devcontainer/devcontainer.json`](../../../sniplink/.devcontainer/devcontainer.json)

## Code and commands, in lesson order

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
cd sniplink
docker compose -f compose.yaml -f compose.dev.yaml up --build --watch
```

**Run in a terminal**

```bash
docker build --target dev -t sniplink-api:dev api
docker run --rm -p 3000:3000 \
  -v "$PWD/api/src":/app/src \
  sniplink-api:dev
```

**File: `sniplink/.devcontainer/devcontainer.json`**

```json
{
  "name": "SnipLink",
  "dockerComposeFile": ["../compose.yaml", "../compose.dev.yaml"],
  "service": "api",
  "workspaceFolder": "/app",
  "runServices": ["api", "db", "cache"],
  "forwardPorts": [3000],
  "customizations": {
    "vscode": {
      "extensions": ["dbaeumer.vscode-eslint"]
    }
  },
  "remoteUser": "node"
}
```
