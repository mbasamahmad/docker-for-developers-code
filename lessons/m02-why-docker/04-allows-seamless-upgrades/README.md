# Allows Seamless Upgrades

**Module 2: Why Docker?** · Lesson 4 · REFRESHED

*Explore how images make upgrades predictable and rollbacks fast.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker pull ghcr.io/mian-basam/sniplink-api:1.1.0
docker stop sniplink-api && docker rm sniplink-api
docker run -d --name sniplink-api -p 3000:3000 ghcr.io/mian-basam/sniplink-api:1.1.0
```
