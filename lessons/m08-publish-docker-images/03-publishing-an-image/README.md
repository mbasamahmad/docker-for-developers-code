# Publishing an Image

**Module 8: Publish Docker Images** · Lesson 3 · REFRESHED

*Tag the slug tool with a full registry name and push it.*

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

**Run in a terminal**

```bash
cd m06-create-images/03-slug-cli
docker build -t sniplink-slug:1.0.0 .
docker run --rm sniplink-slug:1.0.0 https://example.com
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
https://example.com -> 0d8VzSQ
```

**Run in a terminal**

```bash
docker run -d --name registry -p 5000:5000 registry:3
```

**Run in a terminal**

```bash
docker tag sniplink-slug:1.0.0 localhost:5000/sniplink-slug:1.0.0
docker push localhost:5000/sniplink-slug:1.0.0
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
The push refers to repository [localhost:5000/sniplink-slug]
...
1.0.0: digest: sha256:... size: ...
```

**Run in a terminal**

```bash
curl -s http://localhost:5000/v2/_catalog
curl -s http://localhost:5000/v2/sniplink-slug/tags/list
```

**Expected output (IDs, sizes and times will differ on your machine)**

```json
{"repositories":["sniplink-slug"]}
{"name":"sniplink-slug","tags":["1.0.0"]}
```

**Run in a terminal**

```bash
docker tag sniplink-slug:1.0.0 localhost:5000/sniplink-slug:1.0
docker push localhost:5000/sniplink-slug:1.0
```
