# Private Registries

**Module 8: Publish Docker Images** · Lesson 8 · REFRESHED

*Run your own registry and decide when a managed private registry is the better choice.*

**Run commands from:** `m06-create-images/05-slug-cli-param`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker rm -f registry
docker volume create registry-data
docker run -d --name registry --restart unless-stopped \
  -p 5000:5000 -v registry-data:/var/lib/registry registry:3
```

**Run in a terminal**

```bash
docker logout
docker logout ghcr.io
```
