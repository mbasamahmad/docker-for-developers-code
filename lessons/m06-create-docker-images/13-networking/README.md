# Networking

**Module 6: Create Docker Images** · Lesson 13 · REFRESHED

*Connect containers on a user-defined network so they can find each other by name.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker network create sniplink-net
docker run -d --name cache --network sniplink-net redis:8-alpine
```

**Run in a terminal**

```bash
docker run --rm --network sniplink-net redis:8-alpine redis-cli -h cache ping
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
PONG
```

**Run in a terminal**

```bash
docker run -d --name cache-dev --network sniplink-net -p 127.0.0.1:6379:6379 redis:8-alpine
```

**Run in a terminal**

```bash
docker rm -f cache cache-dev
docker network rm sniplink-net
```
