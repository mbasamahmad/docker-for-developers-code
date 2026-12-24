# Tags Matter

**Module 6: Create Docker Images** · Lesson 6 · REFRESHED

*Choose image tags that tell people exactly which version they run, and pin the base images you build on.*

**Run commands from:** `m06-create-images/03-slug-cli`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker build -t sniplink-slug:1.0.0 .
docker tag sniplink-slug:1.0.0 sniplink-slug:1.0
docker tag sniplink-slug:1.0.0 sniplink-slug:1
docker image ls sniplink-slug
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
REPOSITORY      TAG     IMAGE ID       CREATED          SIZE
sniplink-slug   1       0b9d2c41e7a3   20 seconds ago   165MB
sniplink-slug   1.0     0b9d2c41e7a3   20 seconds ago   165MB
sniplink-slug   1.0.0   0b9d2c41e7a3   20 seconds ago   165MB
```

**Run in a terminal**

```bash
docker build -t sniplink-slug:$(git rev-parse --short HEAD) .
```
