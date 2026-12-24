# Size Matters

**Module 8: Publish Docker Images** · Lesson 9 · REFRESHED

*Shrink an image by choosing a slim base, combining steps, and installing only what you need.*

**Run commands from:** `m08-publish-images/size-matters`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m08-publish-images/size-matters/before/Dockerfile`](../../../m08-publish-images/size-matters/before/Dockerfile)
- [`m08-publish-images/size-matters/after/Dockerfile`](../../../m08-publish-images/size-matters/after/Dockerfile)
- [`m08-publish-images/size-matters/after/.dockerignore`](../../../m08-publish-images/size-matters/after/.dockerignore)

## Code and commands, in lesson order

**File: `m08-publish-images/size-matters/before/Dockerfile`**

```dockerfile
# A first attempt that works but produces a large image. Do not copy this one.
FROM debian:13
RUN apt-get update
RUN apt-get install -y qrencode curl vim
COPY . /app
WORKDIR /app
ENTRYPOINT ["qrencode", "-t", "ANSIUTF8"]
```

**File: `m08-publish-images/size-matters/after/Dockerfile`**

```dockerfile
# Same tool, much smaller image.
FROM debian:13-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends qrencode \
 && rm -rf /var/lib/apt/lists/*
ENTRYPOINT ["qrencode", "-t", "ANSIUTF8"]
```

**File: `m08-publish-images/size-matters/after/.dockerignore`**

```text
.git
*.md
```

**Run in a terminal**

```bash
docker build -t sniplink-qr:before m08-publish-images/size-matters/before
docker build -t sniplink-qr:after  m08-publish-images/size-matters/after
docker image ls sniplink-qr
docker run --rm sniplink-qr:after "http://localhost:8080/r/0AQvtID"
```
