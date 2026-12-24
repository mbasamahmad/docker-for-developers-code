# Exercise Solution

**Module 6: Create Docker Images** · Lesson 9 · REFRESHED

*Compare your commands for running Adminer with a working solution.*

**Run commands from:** `m06-create-images/05-slug-cli-param`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m06-create-images/05-slug-cli-param/slug.js`](../../../m06-create-images/05-slug-cli-param/slug.js)
- [`m06-create-images/05-slug-cli-param/Dockerfile`](../../../m06-create-images/05-slug-cli-param/Dockerfile)

## Code and commands, in lesson order

**File: `m06-create-images/05-slug-cli-param/slug.js`**

```javascript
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
```

**File: `m06-create-images/05-slug-cli-param/Dockerfile`**

```dockerfile
FROM node:26-alpine
WORKDIR /app
COPY slug.js ./
ENV SLUG_LENGTH=7
ENTRYPOINT ["node", "slug.js"]
```

**Run in a terminal**

```bash
docker build -t sniplink-slug:param .
docker run --rm -e SLUG_LENGTH=9 sniplink-slug:param https://example.com
docker run --rm -e SLUG_LENGTH=12 sniplink-slug:param https://example.com
echo "exit code: $?"
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
https://example.com -> 050d8VzSQ
SLUG_LENGTH must be a whole number from 4 to 9
exit code: 1
```

**Run in a terminal**

```bash
docker image inspect --format '{{json .Config.Env}}' sniplink-slug:param
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
["PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin","NODE_VERSION=24...","YARN_VERSION=...","SLUG_LENGTH=7"]
```
