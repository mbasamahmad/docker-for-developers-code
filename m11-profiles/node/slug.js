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
