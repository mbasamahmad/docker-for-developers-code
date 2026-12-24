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
