# Exercise Solution

**Module 5: Use Docker Images** · Lesson 8 · REFRESHED

*Compare your commands for running Adminer with a working solution.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker run -d --name sniplink-adminer -p 8080:8080 adminer:5
```

**Run in a terminal**

```bash
docker ps --filter name=sniplink-adminer --format '{{.Names}} {{.Status}} {{.Ports}}'
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
sniplink-adminer Up 5 seconds 0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp
```

**Run in a terminal**

```bash
curl -s -o /dev/null -w "%{http_code}\n" http://localhost:8080
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
200
```

**Run in a terminal**

```bash
docker logs --tail 3 sniplink-adminer
```

**Run in a terminal**

```bash
docker rm -f sniplink-adminer
```
