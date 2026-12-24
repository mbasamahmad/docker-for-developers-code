# Where Do Images Come From?

**Module 5: Use Docker Images** · Lesson 10 · REFRESHED

*Read an image reference and understand where Docker finds the image it names.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker pull redis:8-alpine
docker image ls
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
REPOSITORY   TAG             IMAGE ID       CREATED       SIZE
redis        8-alpine        5d8f0e2c4b1a   2 weeks ago   61MB
postgres     18-alpine       9e4b7a1f3c22   3 weeks ago   278MB
nginx        stable-alpine   c1b2d3e4f5a6   4 weeks ago   48MB
debian       13-slim         0a1b2c3d4e5f   4 weeks ago   78MB
```

**Run in a terminal**

```bash
docker search --filter is-official=true redis
```
