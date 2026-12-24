# BuildKit, Cache Mounts, and Multi-Platform Images

**Module 8: Publish Docker Images** · Lesson 10 · NEW LESSON

*Speed up builds with cache mounts and publish one tag that runs on both Intel and Arm machines.*

**Run commands from:** `m08-publish-images/buildkit`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m08-publish-images/buildkit/Dockerfile`](../../../m08-publish-images/buildkit/Dockerfile)

## Code and commands, in lesson order

**File: `m08-publish-images/buildkit/Dockerfile`**

```dockerfile
# syntax=docker/dockerfile:1
FROM node:26-alpine
WORKDIR /app
COPY package.json package-lock.json ./
# The cache mount keeps npm's download cache between builds without adding it to the image.
RUN --mount=type=cache,target=/root/.npm npm ci --omit=dev
COPY . .
USER node
CMD ["node", "server.js"]
```

**Run in a terminal**

```bash
docker build -f m08-publish-images/buildkit/Dockerfile -t sniplink-node:dev m11-profiles/node
```

**Run in a terminal**

```bash
docker buildx ls
```

**Run in a terminal**

```bash
docker buildx create --name sniplink-builder --driver docker-container --use
docker buildx inspect --bootstrap
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
exec /usr/local/bin/docker-entrypoint.sh: exec format error
```

**Run in a terminal**

```bash
docker buildx build \
  --platform linux/amd64,linux/arm64 \
  -t localhost:5000/sniplink-slug:2.1.0 \
  --push \
  m06-create-images/05-slug-cli-param
```

**Run in a terminal**

```bash
docker buildx imagetools inspect localhost:5000/sniplink-slug:2.1.0
```
