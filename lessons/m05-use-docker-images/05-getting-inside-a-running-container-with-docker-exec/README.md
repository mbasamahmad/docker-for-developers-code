# Getting Inside a Running Container with docker exec

**Module 5: Use Docker Images** · Lesson 5 · NEW LESSON

*Run extra commands inside a running container to inspect and debug it.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker run -d --name sniplink-cache redis:8-alpine
```

**Run in a terminal**

```bash
docker exec sniplink-cache redis-cli SET link:0AQvtID https://docs.docker.com/compose/
docker exec sniplink-cache redis-cli GET link:0AQvtID
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
OK
"https://docs.docker.com/compose/"
```

**Run in a terminal (interactive or keeps running: use its own terminal, stop with Ctrl-C)**

```bash
docker exec -it sniplink-cache sh
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
/data # redis-cli KEYS 'link:*'
1) "link:0AQvtID"
/data # ps
PID   USER     TIME  COMMAND
    1 redis     0:00 redis-server *:6379
   18 root      0:00 sh
   25 root      0:00 ps
/data # exit
```

**Run in a terminal**

```bash
docker rm -f sniplink-cache
```
