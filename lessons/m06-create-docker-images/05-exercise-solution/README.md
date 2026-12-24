# Exercise Solution

**Module 6: Create Docker Images** · Lesson 5 · REFRESHED

*Compare your commands for running Adminer with a working solution.*

**Run commands from:** `m06-create-images/03-slug-cli`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m06-create-images/03-slug-cli/Dockerfile`](../../../m06-create-images/03-slug-cli/Dockerfile)

## Code and commands, in lesson order

**File: `m06-create-images/03-slug-cli/Dockerfile`**

```dockerfile
FROM node:26-alpine
WORKDIR /app
COPY slug.js ./
ENTRYPOINT ["node", "slug.js"]
```

**Run in a terminal**

```bash
docker build -t sniplink-slug .
docker run --rm sniplink-slug https://example.com
docker run --rm sniplink-slug https://docs.docker.com/compose/
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
https://example.com -> 0d8VzSQ
https://docs.docker.com/compose/ -> 0AQvtID
```

**Run in a terminal**

```bash
docker run --rm sniplink-slug
echo "exit code: $?"
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
Usage: slug <url>
exit code: 1
```
