# One Tool to Rule Them All

**Module 10: Forget SDK Installs** · Lesson 1 · REFRESHED

*Run Go, Node.js, and Python toolchains in containers instead of installing them on your machine.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
cd m10-forget-sdk-installs/sniplink-edge
docker run --rm -v "$PWD":/src -w /src golang:1.27-alpine go test ./...
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
ok   github.com/mian-basam/docker-for-developers-code/sniplink-edge 0.004s
```

**Run in a terminal**

```bash
docker run --rm node:24-alpine node --version
docker run --rm python:3.14-slim python -c "import sys; print(sys.version)"
docker run --rm -v "$PWD":/src -w /src golang:1.27-alpine go vet ./...
```

**Run in a terminal**

```bash
docker run --rm -v "$PWD":/src -w /src golang:1.27-alpine go build ./...
```

**Bash snippet**

```bash
#!/bin/sh
# test.sh: run the Go tests with the project's pinned toolchain
exec docker run --rm -v "$PWD":/src -w /src golang:1.27-alpine go test ./...
```
