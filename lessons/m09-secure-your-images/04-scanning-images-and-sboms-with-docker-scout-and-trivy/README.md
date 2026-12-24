# Scanning Images and SBOMs with Docker Scout and Trivy

**Module 9: Secure Your Images** · Lesson 4 · NEW LESSON

*Find known vulnerabilities in your images, list what is inside them, and fix what the scan reports.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker scout quickview sniplink-api:1.0.0
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
  Target     │  sniplink-api:1.0.0   │    0C     1H     2M     0L
    digest   │  4f1c...              │
  Base image │  node:24-alpine       │    0C     1H     2M     0L
```

**Run in a terminal**

```bash
docker scout cves sniplink-api:1.0.0
docker scout cves --only-severity critical,high sniplink-api:1.0.0
```

**Run in a terminal**

```bash
docker run --rm -v /var/run/docker.sock:/var/run/docker.sock \
  aquasec/trivy:latest image --severity HIGH,CRITICAL sniplink-api:1.0.0
```

**Run in a terminal**

```bash
docker buildx build --sbom=true --provenance=mode=max \
  -t ghcr.io/mian-basam/sniplink-api:1.0.0 --push sniplink/api
```

**Run in a terminal**

```bash
docker scout sbom --format list sniplink-api:1.0.0
```
