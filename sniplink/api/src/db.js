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
