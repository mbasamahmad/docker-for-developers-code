// Prints the SnipLink short code for the URL given on the command line.
import { createHash } from "node:crypto";

const ALPHABET = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";

function slug(url, length) {
  let n = createHash("sha256").update(url, "utf8").digest().readUIntBE(0, 6);
  let digits = "";
  while (n > 0) {
    digits = ALPHABET[n % 62] + digits;
    n = Math.floor(n / 62);
  }
  return digits.padStart(9, "0").slice(-length);
}

const url = process.argv[2];
if (!url) {
  console.error("Usage: slug <url>");
  process.exit(1);
}
const length = Number(process.env.SLUG_LENGTH ?? 7);
if (!Number.isInteger(length) || length < 4 || length > 9) {
  console.error("SLUG_LENGTH must be a whole number from 4 to 9");
  process.exit(1);
}
console.log(`${url} -> ${slug(url, length)}`);
