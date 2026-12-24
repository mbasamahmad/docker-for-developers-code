# Writing Your First compose.yaml

**Module 7: Multi-Container Apps with Docker Compose** · Lesson 2 · NEW LESSON

*Write a Compose file that runs the SnipLink API, its database, and its cache.*

**Run commands from:** `sniplink`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`sniplink/api/src/server.js`](../../../sniplink/api/src/server.js)
- [`sniplink/api/src/db.js`](../../../sniplink/api/src/db.js)
- [`sniplink/api/src/cache.js`](../../../sniplink/api/src/cache.js)
- [`sniplink/api/package.json`](../../../sniplink/api/package.json)
- [`sniplink/db/init.sql`](../../../sniplink/db/init.sql)
- [`sniplink/api/Dockerfile`](../../../sniplink/api/Dockerfile)
- [`sniplink/api/.dockerignore`](../../../sniplink/api/.dockerignore)

## Code and commands, in lesson order

**File: `sniplink/api/src/server.js`**

```javascript
import express from "express";
import { slug } from "./slug.js";
import { pool, findByCode, findByUrl, insertLink, recentLinks, countClick } from "./db.js";
import { cache, getCachedUrl, cacheUrl } from "./cache.js";

const PORT = Number(process.env.PORT ?? 3000);
const PUBLIC_BASE_URL = process.env.PUBLIC_BASE_URL ?? `http://localhost:${PORT}`;
const SLUG_LENGTH = Number(process.env.SLUG_LENGTH ?? 7);

const app = express();
app.use(express.json({ limit: "10kb" }));

function log(fields) {
  console.log(JSON.stringify({ time: new Date().toISOString(), ...fields }));
}

function isHttpUrl(value) {
  try {
    const { protocol } = new URL(value);
    return protocol === "http:" || protocol === "https:";
  } catch {
    return false;
  }
}

function toResponse(link) {
  return { ...link, shortUrl: `${PUBLIC_BASE_URL}/r/${link.code}` };
}

// Liveness and readiness in one: the API is healthy only when both
// PostgreSQL and Redis answer.
app.get("/healthz", async (_req, res) => {
  try {
    await pool.query("SELECT 1");
    await cache.ping();
    res.json({ status: "ok" });
  } catch (err) {
    res.status(503).json({ status: "unavailable", error: err.message });
  }
});

app.post("/api/links", async (req, res) => {
  const url = req.body?.url;
  if (typeof url !== "string" || !isHttpUrl(url)) {
    return res.status(400).json({ error: "Send a JSON body like {\"url\": \"https://...\"}" });
  }

  const existing = await findByUrl(url);
  if (existing) return res.json(toResponse(existing));

  // Two different URLs can produce the same code. When that happens,
  // we salt the input and try again.
  for (let attempt = 0; attempt < 5; attempt++) {
    const code = slug(attempt === 0 ? url : `${url}#${attempt}`, SLUG_LENGTH);
    if (await insertLink(code, url)) {
      log({ level: "info", msg: "link created", code, url });
      return res.status(201).json(toResponse(await findByCode(code)));
    }
  }
  res.status(500).json({ error: "Could not find a free code, try a longer SLUG_LENGTH" });
});

app.get("/api/links", async (req, res) => {
  const limit = Math.min(Number(req.query.limit ?? 10) || 10, 50);
  res.json((await recentLinks(limit)).map(toResponse));
});

app.get("/api/links/:code", async (req, res) => {
  const link = await findByCode(req.params.code);
  if (!link) return res.status(404).json({ error: "No link with that code" });
  res.json(toResponse(link));
});

app.get("/r/:code", async (req, res) => {
  const { code } = req.params;
  let url = await getCachedUrl(code);
  const source = url ? "cache" : "database";
  if (!url) {
    const link = await findByCode(code);
    if (!link) return res.status(404).send("Short link not found");
    url = link.url;
    await cacheUrl(code, url);
  }
  countClick(code).catch((err) => log({ level: "error", msg: "click count failed", err: err.message }));
  log({ level: "info", msg: "redirect", code, source });
  res.redirect(302, url);
});

// Express 5 forwards rejected promises here.
app.use((err, _req, res, _next) => {
  log({ level: "error", msg: err.message });
  res.status(500).json({ error: "Internal error" });
});

await cache.connect();
const server = app.listen(PORT, () => log({ level: "info", msg: `SnipLink API listening on port ${PORT}` }));

// docker stop sends SIGTERM. Finish in-flight requests, close connections, exit.
async function shutdown(signal) {
  log({ level: "info", msg: `${signal} received, shutting down` });
  server.close(async () => {
    await Promise.allSettled([pool.end(), cache.quit()]);
    process.exit(0);
  });
}
process.on("SIGTERM", shutdown);
process.on("SIGINT", shutdown);
```

**File: `sniplink/api/src/db.js`**

```javascript
import { readFileSync } from "node:fs";
import pg from "pg";

// Read the connection string from a secret file when DATABASE_URL_FILE is set,
// so the password never has to sit in an environment variable.
const connectionString = process.env.DATABASE_URL_FILE
  ? readFileSync(process.env.DATABASE_URL_FILE, "utf8").trim()
  : process.env.DATABASE_URL;

export const pool = new pg.Pool({
  connectionString,
  max: 10,
});

export async function findByCode(code) {
  const { rows } = await pool.query(
    "SELECT code, url, clicks::int AS clicks, created_at AS \"createdAt\" FROM links WHERE code = $1",
    [code]
  );
  return rows[0] ?? null;
}

export async function findByUrl(url) {
  const { rows } = await pool.query(
    "SELECT code, url, clicks::int AS clicks, created_at AS \"createdAt\" FROM links WHERE url = $1",
    [url]
  );
  return rows[0] ?? null;
}

// Returns true when the row was inserted, false when the code is taken.
export async function insertLink(code, url) {
  const result = await pool.query(
    "INSERT INTO links (code, url) VALUES ($1, $2) ON CONFLICT (code) DO NOTHING",
    [code, url]
  );
  return result.rowCount === 1;
}

export async function recentLinks(limit) {
  const { rows } = await pool.query(
    "SELECT code, url, clicks::int AS clicks, created_at AS \"createdAt\" FROM links ORDER BY created_at DESC LIMIT $1",
    [limit]
  );
  return rows;
}

export async function countClick(code) {
  await pool.query("UPDATE links SET clicks = clicks + 1 WHERE code = $1", [code]);
}
```

**File: `sniplink/api/src/cache.js`**

```javascript
import { createClient } from "redis";

export const cache = createClient({ url: process.env.REDIS_URL });
cache.on("error", (err) => console.error(JSON.stringify({ level: "error", msg: "redis", err: err.message })));

const TTL_SECONDS = 3600;

export async function getCachedUrl(code) {
  return cache.get(`link:${code}`);
}

export async function cacheUrl(code, url) {
  await cache.set(`link:${code}`, url, { EX: TTL_SECONDS });
}
```

**File: `sniplink/api/package.json`**

```json
{
  "name": "sniplink-api",
  "version": "1.0.0",
  "description": "SnipLink URL shortener API for the Docker for Developers course",
  "author": "Mian Basam Ahmad",
  "license": "MIT",
  "type": "module",
  "main": "src/server.js",
  "scripts": {
    "start": "node src/server.js",
    "dev": "node --watch src/server.js",
    "test": "node --test"
  },
  "engines": {
    "node": ">=22"
  },
  "dependencies": {
    "express": "^5.3.0",
    "pg": "^8.23.1",
    "redis": "^6.4.0"
  }
}
```

**File: `sniplink/db/init.sql`**

```sql
-- Runs once, the first time the PostgreSQL container starts with an empty volume.
CREATE TABLE IF NOT EXISTS links (
    code       VARCHAR(9)  PRIMARY KEY,
    url        TEXT        NOT NULL,
    clicks     BIGINT      NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS links_url_idx ON links (url);
```

**File: `sniplink/api/Dockerfile`**

```dockerfile
# syntax=docker/dockerfile:1

# ---- base: shared by the dev and prod targets ----
FROM node:26-alpine AS base
WORKDIR /app
COPY package.json package-lock.json ./

# ---- dev: all dependencies, restarts on file changes ----
FROM base AS dev
ENV NODE_ENV=development
RUN --mount=type=cache,target=/root/.npm npm ci
COPY src ./src
USER node
EXPOSE 3000
CMD ["node", "--watch", "src/server.js"]

# ---- prod: runtime dependencies only, runs as the node user ----
FROM base AS prod
ENV NODE_ENV=production
RUN --mount=type=cache,target=/root/.npm npm ci --omit=dev
COPY src ./src
USER node
EXPOSE 3000
HEALTHCHECK --interval=15s --timeout=3s --start-period=10s --retries=3 \
  CMD ["node", "-e", "fetch('http://127.0.0.1:3000/healthz').then(r => process.exit(r.ok ? 0 : 1)).catch(() => process.exit(1))"]
CMD ["node", "src/server.js"]
```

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

**YAML snippet**

```yaml
name: sniplink

services:
  db:
    image: postgres:19-alpine
    environment:
      POSTGRES_USER: sniplink
      POSTGRES_DB: sniplink
      POSTGRES_PASSWORD: change-me
    volumes:
      - ./db/init.sql:/docker-entrypoint-initdb.d/01-init.sql:ro

  cache:
    image: redis:8-alpine

  api:
    build:
      context: ./api
      target: prod
    ports:
      - "3000:3000"
    environment:
      DATABASE_URL: postgres://sniplink:change-me@db:5432/sniplink
      REDIS_URL: redis://cache:6379
    depends_on:
      - db
      - cache
```

**Run in a terminal**

```bash
docker compose up -d --build
docker compose ps
```

**Run in a terminal**

```bash
curl -s -X POST http://localhost:3000/api/links \
  -H "Content-Type: application/json" \
  -d '{"url": "https://docs.docker.com/compose/"}'
```

**Expected output (IDs, sizes and times will differ on your machine)**

```json
{"code":"0AQvtID","url":"https://docs.docker.com/compose/","clicks":0,"createdAt":"2026-12-18T10:40:52.494Z","shortUrl":"http://localhost:3000/r/0AQvtID"}
```

**Run in a terminal**

```bash
docker compose exec db psql -U sniplink -c "select * from links;"
```
