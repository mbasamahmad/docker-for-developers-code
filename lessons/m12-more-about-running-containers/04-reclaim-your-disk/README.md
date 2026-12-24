# Reclaim Your Disk

**Module 12: More About Running Containers** · Lesson 4 · REFRESHED

*Find out what is using disk space and remove what you no longer need.*

**Run commands from:** `sniplink`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker system df
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
TYPE            TOTAL     ACTIVE    SIZE      RECLAIMABLE
Images          23        5         4.812GB   3.902GB (81%)
Containers      9         4         2.1MB     1.3MB (61%)
Local Volumes   6         2         412.6MB   180.2MB (43%)
Build Cache     118       0         2.246GB   2.246GB
```

**Run in a terminal**

```bash
docker image prune -a --filter until=24h
docker builder prune --filter until=24h
```

**Run in a terminal**

```bash
docker system prune
```
