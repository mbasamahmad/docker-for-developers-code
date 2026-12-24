# Building Rationally: Easy CI

**Module 10: Forget SDK Installs** · Lesson 2 · REFRESHED

*Build, test, and publish an image in GitHub Actions with nothing but Docker on the runner.*

**Run commands from:** `.github/workflows`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`.github/workflows/sniplink-edge.yml`](../../../.github/workflows/sniplink-edge.yml)

## Code and commands, in lesson order

**Run in a terminal**

```bash
cd m10-forget-sdk-installs/sniplink-edge
docker build --target test .
```

**File: `.github/workflows/sniplink-edge.yml`**

```yaml
name: sniplink-edge image

on:
  push:
    branches: [main]
    tags: ["v*.*.*"]
    paths: ["m10-forget-sdk-installs/sniplink-edge/**", ".github/workflows/sniplink-edge.yml"]
  pull_request:
    paths: ["m10-forget-sdk-installs/sniplink-edge/**"]

permissions:
  contents: read
  packages: write

env:
  CONTEXT: m10-forget-sdk-installs/sniplink-edge
  IMAGE: ghcr.io/${{ github.repository_owner }}/sniplink-edge

jobs:
  test-build-push:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v7

      - uses: docker/setup-qemu-action@v4
      - uses: docker/setup-buildx-action@v4

      - name: Run the tests inside the build
        uses: docker/build-push-action@v7
        with:
          context: ${{ env.CONTEXT }}
          target: test
          cache-from: type=gha
          cache-to: type=gha,mode=max

      - name: Log in to GitHub Container Registry
        if: github.event_name != 'pull_request'
        uses: docker/login-action@v4
        with:
          registry: ghcr.io
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}

      - name: Work out tags
        id: meta
        uses: docker/metadata-action@v6
        with:
          images: ${{ env.IMAGE }}
          tags: |
            type=semver,pattern={{version}}
            type=semver,pattern={{major}}.{{minor}}
            type=sha
            type=raw,value=latest,enable={{is_default_branch}}

      - name: Build for amd64 and arm64, then push
        uses: docker/build-push-action@v7
        with:
          context: ${{ env.CONTEXT }}
          target: final
          platforms: linux/amd64,linux/arm64
          push: ${{ github.event_name != 'pull_request' }}
          tags: ${{ steps.meta.outputs.tags }}
          labels: ${{ steps.meta.outputs.labels }}
          cache-from: type=gha
          cache-to: type=gha,mode=max
```

**Run in a terminal**

```bash
docker pull ghcr.io/<your-user>/sniplink-edge:latest
```
