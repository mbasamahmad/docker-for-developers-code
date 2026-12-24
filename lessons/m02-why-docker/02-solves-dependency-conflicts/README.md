# Solves Dependency Conflicts

**Module 2: Why Docker?** · Lesson 2 · REFRESHED

*See how containers let apps with incompatible dependencies run side by side on one machine.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker run --rm node:24-alpine node --version
docker run --rm node:18-alpine node --version
```
