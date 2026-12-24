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
