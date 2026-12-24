# Restart Mode

**Module 12: More About Running Containers** · Lesson 1 · REFRESHED

*Choose a restart policy so that Docker brings a container back after it stops.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker run -d --name flaky --restart on-failure:3 debian:13-slim \
  sh -c 'echo started; sleep 2; exit 1'
```

**Run in a terminal**

```bash
docker inspect -f '{{.RestartCount}}' flaky
docker logs flaky
docker ps -a --filter name=flaky
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
3
started
started
started
started
CONTAINER ID   IMAGE            COMMAND                  CREATED          STATUS                     PORTS   NAMES
5c1e0a9b2f7d   debian:13-slim   "sh -c 'echo started…"   20 seconds ago   Exited (1) 6 seconds ago           flaky
```

**Run in a terminal**

```bash
docker update --restart unless-stopped flaky
docker rm -f flaky
```
