# Troubleshooting Common Errors

**Module 12: More About Running Containers** · Lesson 6 · NEW LESSON

*Recognize the errors that Docker users meet most often and fix each one quickly.*

**Run commands from:** `sniplink/api`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Expected output (IDs, sizes and times will differ on your machine)**

```text
Error response from daemon: ... Bind for 0.0.0.0:8080 failed: port is already allocated
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
exec /usr/local/bin/docker-entrypoint.sh: exec format error
```

**Run in a terminal**

```bash
docker buildx build --platform linux/amd64,linux/arm64 -t ghcr.io/mian-basam/sniplink-api:1.0.0 --push .
```

**Run in a terminal**

```bash
docker run --rm --user "$(id -u):$(id -g)" -v "$PWD/data:/data" debian:13-slim touch /data/ok
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?
```

**Run in a terminal**

```bash
docker network create sniplink-net
docker run -d --name cache --network sniplink-net redis:8-alpine
docker run --rm --network sniplink-net redis:8-alpine redis-cli -h cache ping
```
