# Rootless Docker and Docker Desktop Alternatives

**Module 3: Get Docker up and Running** · Lesson 3 · NEW LESSON

*Run containers without root privileges and learn about other tools that run the same images.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
sudo apt-get install -y uidmap
dockerd-rootless-setuptool.sh install
docker context use rootless
docker run --rm hello-world
```

**Run in a terminal**

```bash
docker context ls
docker context use default
```
