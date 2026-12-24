# The Build Context and .dockerignore

**Module 6: Create Docker Images** · Lesson 10 · NEW LESSON

*Control which files Docker sends to the builder, and keep secrets and clutter out of your images.*

**Run commands from:** `sniplink/api`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`sniplink/api/.dockerignore`](../../../sniplink/api/.dockerignore)

## Code and commands, in lesson order

**File: `sniplink/api/.dockerignore`**

```text
node_modules
npm-debug.log
test
.git
.env
*.md
Dockerfile
.dockerignore
```

**Run in a terminal**

```bash
docker build -f docker/api.Dockerfile -t sniplink-api ./api
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
 => [internal] load build context                                       0.1s
 => => transferring context: 4.21kB                                     0.0s
```
