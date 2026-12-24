# Basic Concepts

**Module 4: Basic Concepts** · Lesson 1 · REFRESHED

*Define images, containers, layers, registries, Dockerfiles, volumes, and networks, and see how they fit together.*

**Run commands from:** `m06-create-images/03-slug-cli`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m06-create-images/03-slug-cli/Dockerfile`](../../../m06-create-images/03-slug-cli/Dockerfile)

## Code and commands, in lesson order

**File: `m06-create-images/03-slug-cli/Dockerfile`**

```dockerfile
FROM node:24-alpine
WORKDIR /app
COPY slug.js ./
ENTRYPOINT ["node", "slug.js"]
```
