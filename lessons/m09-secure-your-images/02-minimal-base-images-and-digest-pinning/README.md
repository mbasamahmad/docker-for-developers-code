# Minimal Base Images and Digest Pinning

**Module 9: Secure Your Images** · Lesson 2 · NEW LESSON

*Choose a small base image and pin it so every build uses exactly the bytes you tested.*

**Run commands from:** `sniplink/api`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker buildx imagetools inspect node:26-alpine
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
Name:      docker.io/library/node:26-alpine
MediaType: application/vnd.oci.image.index.v1+json
Digest:    sha256:<digest>
```

**Dockerfile snippet**

```dockerfile
FROM node:26-alpine@sha256:<digest>
```
