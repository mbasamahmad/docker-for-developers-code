#!/usr/bin/env bash
# Do-It-Yourself: Run a Container  (Module 5: Use Docker Images)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
docker run debian:13-slim sh -c 'echo -n https://example.com | sha256sum'

# ---- Step 2 ----
cd "$REPO"
docker run --rm node:26-alpine node -e '
const c = require("crypto");
const A = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
let n = c.createHash("sha256").update(process.argv[1]).digest().readUIntBE(0, 6), s = "";
while (n > 0) { s = A[n % 62] + s; n = Math.floor(n / 62); }
console.log(s.padStart(9, "0").slice(-7));
' https://example.com

# ---- Step 3 (INTERACTIVE) ----
cd "$REPO"
docker run -it --rm --name playground debian:13-slim bash
