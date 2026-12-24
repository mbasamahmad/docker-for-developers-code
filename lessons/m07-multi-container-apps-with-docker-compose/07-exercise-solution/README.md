# Exercise Solution

**Module 7: Multi-Container Apps with Docker Compose** · Lesson 7 · REFRESHED

*Compare your commands for running Adminer with a working solution.*

**Run commands from:** `sniplink`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`sniplink/web/default.conf`](../../../sniplink/web/default.conf)
- [`sniplink/web/Dockerfile`](../../../sniplink/web/Dockerfile)
- [`sniplink/web/site/index.html`](../../../sniplink/web/site/index.html)
- [`sniplink/web/site/app.js`](../../../sniplink/web/site/app.js)
- [`sniplink/web/site/styles.css`](../../../sniplink/web/site/styles.css)

## Code and commands, in lesson order

**File: `sniplink/web/default.conf`**

```nginx
# SnipLink web front end: serve the static site, forward API and redirect calls to the api service.
server {
    listen 80;
    server_name _;

    root /usr/share/nginx/html;
    index index.html;

    location /api/ {
        proxy_pass http://api:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }

    location /r/ {
        proxy_pass http://api:3000;
        proxy_set_header Host $host;
    }

    location = /healthz {
        access_log off;
        return 200 "ok\n";
    }
}
```

**File: `sniplink/web/Dockerfile`**

```dockerfile
# syntax=docker/dockerfile:1
FROM nginx:stable-alpine
COPY default.conf /etc/nginx/conf.d/default.conf
COPY site/ /usr/share/nginx/html/
HEALTHCHECK --interval=15s --timeout=3s CMD wget -qO- http://127.0.0.1/healthz || exit 1
```

**YAML snippet**

```yaml
  web:
    build: ./web
    ports:
      - "8080:80"
    depends_on:
      api:
        condition: service_healthy
    networks: [public]
    restart: unless-stopped
```

**File: `sniplink/web/site/index.html`**

```html
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SnipLink</title>
  <link rel="stylesheet" href="styles.css">
</head>
<body>
  <main>
    <h1>SnipLink</h1>
    <p class="tagline">Turn a long link into a short one.</p>
    <form id="shorten-form">
      <input id="url" type="url" placeholder="https://example.com/a/very/long/path" required>
      <button type="submit">Shorten</button>
    </form>
    <p id="result" role="status"></p>
    <h2>Recent links</h2>
    <table>
      <thead><tr><th>Short link</th><th>Original URL</th><th>Clicks</th></tr></thead>
      <tbody id="recent"></tbody>
    </table>
  </main>
  <script src="app.js"></script>
</body>
</html>
```

**File: `sniplink/web/site/app.js`**

```javascript
const form = document.getElementById("shorten-form");
const input = document.getElementById("url");
const result = document.getElementById("result");
const recent = document.getElementById("recent");

function row(link) {
  const tr = document.createElement("tr");
  const short = document.createElement("a");
  short.href = link.shortUrl;
  short.textContent = link.code;
  const cells = [short, link.url, String(link.clicks)];
  for (const value of cells) {
    const td = document.createElement("td");
    if (value instanceof Node) td.append(value); else td.textContent = value;
    tr.append(td);
  }
  return tr;
}

async function loadRecent() {
  const res = await fetch("/api/links?limit=10");
  const links = await res.json();
  recent.replaceChildren(...links.map(row));
}

form.addEventListener("submit", async (event) => {
  event.preventDefault();
  const res = await fetch("/api/links", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ url: input.value }),
  });
  const body = await res.json();
  result.textContent = res.ok ? `Short link: ${body.shortUrl}` : `Error: ${body.error}`;
  if (res.ok) {
    input.value = "";
    loadRecent();
  }
});

loadRecent();
```

**File: `sniplink/web/site/styles.css`**

```css
body { font-family: system-ui, sans-serif; margin: 0; background: #f6f8fa; color: #1f2328; }
main { max-width: 760px; margin: 3rem auto; padding: 0 1rem; }
h1 { margin-bottom: 0; color: #0b5cad; }
.tagline { margin-top: .25rem; color: #57606a; }
form { display: flex; gap: .5rem; margin: 1.5rem 0 .5rem; }
input { flex: 1; padding: .6rem; font-size: 1rem; border: 1px solid #d0d7de; border-radius: 6px; }
button { padding: .6rem 1.2rem; font-size: 1rem; border: 0; border-radius: 6px; background: #0b5cad; color: #fff; cursor: pointer; }
table { width: 100%; border-collapse: collapse; background: #fff; }
th, td { text-align: left; padding: .5rem; border-bottom: 1px solid #d0d7de; word-break: break-all; }
```

**Run in a terminal**

```bash
curl -i http://localhost:8080/r/0AQvtID
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
HTTP/1.1 302 Found
Server: nginx
Location: https://docs.docker.com/compose/
```
