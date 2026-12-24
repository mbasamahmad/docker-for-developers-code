# Introduction

**Module 11: Docker with Common Development Profiles** · Lesson 1 · REFRESHED

*Learn what this course covers and how it helps you ship software with Docker.*

**Run commands from:** `m11-profiles/${LANGUAGE}`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m11-profiles/shared/index.html`](../../../m11-profiles/shared/index.html)

## Code and commands, in lesson order

**File: `m11-profiles/shared/index.html`**

```html
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>SnipLink slug service</title>
  <style>
    body { font-family: system-ui, sans-serif; max-width: 640px; margin: 3rem auto; padding: 0 1rem; }
    input { width: 70%; padding: .5rem; } button { padding: .5rem 1rem; }
    pre { background: #f6f8fa; padding: 1rem; }
  </style>
</head>
<body>
  <h1>SnipLink slug service</h1>
  <form id="f">
    <input id="url" type="url" placeholder="https://example.com" required>
    <button>Get code</button>
  </form>
  <pre id="out">The JSON response appears here.</pre>
  <script>
    document.getElementById("f").addEventListener("submit", async (e) => {
      e.preventDefault();
      const url = encodeURIComponent(document.getElementById("url").value);
      const res = await fetch(`/api/slug?url=${url}&length=7`);
      document.getElementById("out").textContent = JSON.stringify(await res.json(), null, 2);
    });
  </script>
</body>
</html>
```

**Run in a terminal**

```bash
docker build -t sniplink-<language> .
docker run --rm -p 8080:8080 sniplink-<language>
curl "http://localhost:8080/api/slug?url=https://example.com"
```

**Run in a terminal**

```bash
cd my-new-service
docker init
```
