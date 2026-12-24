# Node.js

**Module 11: Docker with Common Development Profiles** · Lesson 3 · REFRESHED

*Containerize the slug service with Express 5 and production-only dependencies.*

**Run commands from:** `m11-profiles/node`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m11-profiles/node/slug.js`](../../../m11-profiles/node/slug.js)
- [`m11-profiles/node/server.js`](../../../m11-profiles/node/server.js)
- [`m11-profiles/node/package.json`](../../../m11-profiles/node/package.json)
- [`m11-profiles/node/.dockerignore`](../../../m11-profiles/node/.dockerignore)
- [`m11-profiles/node/Dockerfile`](../../../m11-profiles/node/Dockerfile)

## Code and commands, in lesson order

**File: `m11-profiles/node/slug.js`**

```javascript
// Turns a long URL into a short, deterministic code.
// The same algorithm is used by every language profile in the course,
// so the same URL always produces the same code.
import { createHash } from "node:crypto";

const ALPHABET = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
export const MIN_LENGTH = 4;
export const MAX_LENGTH = 9;

export function slug(url, length = 7) {
  if (!Number.isInteger(length) || length < MIN_LENGTH || length > MAX_LENGTH) {
    throw new RangeError(`length must be between ${MIN_LENGTH} and ${MAX_LENGTH}`);
  }
  const digest = createHash("sha256").update(url, "utf8").digest();
  let n = digest.readUIntBE(0, 6); // first 48 bits as an unsigned integer
  let code = "";
  while (n > 0) {
    code = ALPHABET[n % 62] + code;
    n = Math.floor(n / 62);
  }
  return code.padStart(MAX_LENGTH, "0").slice(-length);
}
```

**File: `m11-profiles/node/server.js`**

```javascript
import express from "express";
import { slug, MIN_LENGTH, MAX_LENGTH } from "./slug.js";

const app = express();
const port = Number(process.env.PORT ?? 8080);

app.use(express.static("public"));

app.get("/api/slug", (req, res) => {
  const { url } = req.query;
  const length = Number(req.query.length ?? 7);
  if (!url) {
    return res.status(400).json({ error: "the url query parameter is required" });
  }
  if (!Number.isInteger(length) || length < MIN_LENGTH || length > MAX_LENGTH) {
    return res.status(400).json({ error: "length must be a number between 4 and 9" });
  }
  res.json({ url, code: slug(url, length), length, runtime: "node" });
});

app.listen(port, () => console.log(`SnipLink (Node.js) listening on port ${port}`));
```

**File: `m11-profiles/node/package.json`**

```json
{
  "name": "sniplink-node-profile",
  "version": "1.0.0",
  "author": "Mian Basam Ahmad",
  "license": "MIT",
  "type": "module",
  "scripts": { "start": "node server.js" },
  "dependencies": { "express": "^5.3.0" }
}
```

**File: `m11-profiles/node/.dockerignore`**

```text
node_modules
npm-debug.log
Dockerfile
.dockerignore
```

**File: `m11-profiles/node/Dockerfile`**

```dockerfile
# syntax=docker/dockerfile:1
FROM node:24-alpine
ENV NODE_ENV=production
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY . .
USER node
EXPOSE 8080
CMD ["node", "server.js"]
```

**Run in a terminal**

```bash
docker build -t sniplink-node .
docker run --rm -p 8080:8080 sniplink-node
curl "http://localhost:8080/api/slug?url=https://www.educative.io/courses/docker-for-developers"
```

**Expected output (IDs, sizes and times will differ on your machine)**

```json
{"url":"https://www.educative.io/courses/docker-for-developers","code":"la5piYC","length":7,"runtime":"node"}
```

**Run in a terminal**

```bash
curl -i "http://localhost:8080/api/slug?length=5"
```
