# More About Docker Run

**Module 5: Use Docker Images** · Lesson 4 · REFRESHED

*Control how a container starts with the most common docker run options.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker run -d --name landing -p 8080:80 nginx:stable-alpine
curl -s http://localhost:8080 | head -n 4
```

**Text snippet**

```text
# sniplink.env
SLUG_LENGTH=5
PUBLIC_BASE_URL=http://localhost:8080
```

**Run in a terminal**

```bash
docker run --rm --env-file sniplink.env -e SLUG_LENGTH=6 debian:13-slim env
```

**Run in a terminal**

```bash
docker run --rm -w /usr/share debian:13-slim pwd
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
/usr/share
```

**Run in a terminal (interactive or keeps running: use its own terminal, stop with Ctrl-C)**

```bash
docker run --rm -it --entrypoint sh nginx:stable-alpine
```

**Run in a terminal**

```bash
docker run --rm --pull always debian:13-slim cat /etc/debian_version
```

**Run in a terminal**

```bash
docker run --rm --platform linux/arm64 debian:13-slim uname -m
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
aarch64
```

**Run in a terminal**

```bash
docker rm -f landing
```
