# Container Management Commands

**Module 5: Use Docker Images** · Lesson 2 · REFRESHED

*Manage containers through their whole lifecycle with the docker container commands.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker run -d --name ticker debian:13-slim sh -c 'while true; do date; sleep 2; done'
docker ps
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
CONTAINER ID   IMAGE            COMMAND                  CREATED         STATUS         PORTS     NAMES
8c1e0f5a2b9d   debian:13-slim   "sh -c 'while true; …"   3 seconds ago   Up 2 seconds             ticker
```

**Run in a terminal**

```bash
docker ps -a
```

**Run in a terminal (interactive or keeps running: use its own terminal, stop with Ctrl-C)**

```bash
docker run -it --name shell-box debian:13-slim bash
# Press Ctrl-P, then Ctrl-Q
docker ps --filter name=shell-box
docker attach shell-box
```

**Run in a terminal**

```bash
echo "https://docs.docker.com/compose/" > urls.txt
docker cp urls.txt shell-box:/tmp/urls.txt
docker cp shell-box:/etc/os-release ./os-release
```

**Run in a terminal**

```bash
docker rm -f ticker clock shell-box 2>/dev/null
```
