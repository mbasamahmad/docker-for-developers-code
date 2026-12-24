# Exercise: Build an Image and Run It

**Module 6: Create Docker Images** · Lesson 4 · REFRESHED

*Package SnipLink's slug calculator as a command-line image and run it on a URL.*

**Run commands from:** `m06-create-images/03-slug-cli`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m06-create-images/03-slug-cli/slug.js`](../../../m06-create-images/03-slug-cli/slug.js)

## Code and commands, in lesson order

**File: `m06-create-images/03-slug-cli/slug.js`**

```javascript
// Prints the SnipLink short code for the URL given on the command line.
import { createHash } from "node:crypto";

const ALPHABET = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";

function slug(url, length = 7) {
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
console.log(`${url} -> ${slug(url)}`);
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
https://example.com -> 0d8VzSQ
```
