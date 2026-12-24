# Exercise Solution

**Module 8: Publish Docker Images** · Lesson 7 · REFRESHED

*Compare your commands for running Adminer with a working solution.*

**Run commands from:** `m06-create-images/05-slug-cli-param`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m06-create-images/05-slug-cli-param/Dockerfile`](../../../m06-create-images/05-slug-cli-param/Dockerfile)

## Code and commands, in lesson order

**File: `m06-create-images/05-slug-cli-param/Dockerfile`**

```dockerfile
FROM node:24-alpine
WORKDIR /app
COPY slug.js ./
ENV SLUG_LENGTH=7
ENTRYPOINT ["node", "slug.js"]
```

**Run in a terminal**

```bash
docker start registry 2>/dev/null || docker run -d --name registry -p 5000:5000 registry:3
cd m06-create-images/05-slug-cli-param
docker build -t localhost:5000/sniplink-slug:2.0.0 .
docker push localhost:5000/sniplink-slug:2.0.0
curl -s http://localhost:5000/v2/sniplink-slug/tags/list
```

**Expected output (IDs, sizes and times will differ on your machine)**

```json
{"name":"sniplink-slug","tags":["1.0","1.0.0","2.0.0"]}
```

**Run in a terminal**

```bash
docker image rm localhost:5000/sniplink-slug:2.0.0
docker image ls localhost:5000/sniplink-slug
```

**Run in a terminal**

```bash
docker run --rm -e SLUG_LENGTH=9 localhost:5000/sniplink-slug:2.0.0 https://example.com
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
Unable to find image 'localhost:5000/sniplink-slug:2.0.0' locally
2.0.0: Pulling from sniplink-slug
...
https://example.com -> 050d8VzSQ
```
