# Running a Server Container

**Module 5: Use Docker Images** · Lesson 6 · REFRESHED

*Run a web server and a cache server in containers and reach them from your machine.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker run -d --name sniplink-web -p 8080:80 nginx:stable-alpine
docker ps --filter name=sniplink-web
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
CONTAINER ID   IMAGE                 COMMAND                  CREATED         STATUS         PORTS                                     NAMES
a71d3c09e4f2   nginx:stable-alpine   "/docker-entrypoint.…"   4 seconds ago   Up 3 seconds   0.0.0.0:8080->80/tcp, [::]:8080->80/tcp   sniplink-web
```

**Run in a terminal**

```bash
curl -s http://localhost:8080 | grep title
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
<title>Welcome to nginx!</title>
```

**Run in a terminal**

```bash
docker logs --tail 2 sniplink-web
```

**Run in a terminal**

```bash
docker run -d --name sniplink-cache -p 6379:6379 redis:8-alpine
docker exec sniplink-cache redis-cli PING
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
PONG
```

**Run in a terminal**

```bash
docker run -d --name second-web -p 8080:80 nginx:stable-alpine
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
docker: Error response from daemon: ... Bind for 0.0.0.0:8080 failed: port is already allocated
```

**Run in a terminal**

```bash
docker rm -f sniplink-web sniplink-cache second-web
```
