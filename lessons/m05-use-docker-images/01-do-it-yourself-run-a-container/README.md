# Do-It-Yourself: Run a Container

**Module 5: Use Docker Images** · Lesson 1 · REFRESHED

*Run your first containers from official images and see what happens when they finish.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker run debian:13-slim sh -c 'echo -n https://example.com | sha256sum'
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
Unable to find image 'debian:13-slim' locally
13-slim: Pulling from library/debian
Digest: sha256:...
Status: Downloaded newer image for debian:13-slim
100680ad546ce6a577f42f52df33b4cfdca756859e664b8d7de329b150d09ce9  -
```

**Run in a terminal**

```bash
docker run --rm node:24-alpine node -e '
const c = require("crypto");
const A = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
let n = c.createHash("sha256").update(process.argv[1]).digest().readUIntBE(0, 6), s = "";
while (n > 0) { s = A[n % 62] + s; n = Math.floor(n / 62); }
console.log(s.padStart(9, "0").slice(-7));
' https://example.com
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
0d8VzSQ
```

**Run in a terminal (interactive or keeps running: use its own terminal, stop with Ctrl-C)**

```bash
docker run -it --rm --name playground debian:13-slim bash
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
root@3f2a9c1d7b44:/# cat /etc/debian_version
13.1
root@3f2a9c1d7b44:/# exit
```
