# Creating an Image Including Files

**Module 6: Create Docker Images** · Lesson 2 · REFRESHED

*Copy files from your machine into an image with the COPY instruction, and serve them with nginx.*

**Run commands from:** `m06-create-images/02-landing-page`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m06-create-images/02-landing-page/site/index.html`](../../../m06-create-images/02-landing-page/site/index.html)
- [`m06-create-images/02-landing-page/site/about.html`](../../../m06-create-images/02-landing-page/site/about.html)
- [`m06-create-images/02-landing-page/site/style.css`](../../../m06-create-images/02-landing-page/site/style.css)
- [`m06-create-images/02-landing-page/Dockerfile`](../../../m06-create-images/02-landing-page/Dockerfile)

## Code and commands, in lesson order

**Text snippet**

```text
02-landing-page/
├── Dockerfile
└── site/
    ├── about.html
    ├── index.html
    └── style.css
```

**File: `m06-create-images/02-landing-page/site/index.html`**

```html
<!doctype html>
<html lang="en">
<head><meta charset="utf-8"><title>SnipLink is coming</title><link rel="stylesheet" href="style.css"></head>
<body>
  <h1>SnipLink</h1>
  <p>Short links, served from a container.</p>
  <p><a href="about.html">About this page</a></p>
</body>
</html>
```

**File: `m06-create-images/02-landing-page/site/about.html`**

```html
<!doctype html>
<html lang="en">
<head><meta charset="utf-8"><title>About SnipLink</title><link rel="stylesheet" href="style.css"></head>
<body>
  <h1>About</h1>
  <p>This page was copied into an nginx image with a single COPY instruction.</p>
  <p><a href="index.html">Back</a></p>
</body>
</html>
```

**File: `m06-create-images/02-landing-page/site/style.css`**

```css
body { font-family: system-ui, sans-serif; text-align: center; margin-top: 4rem; }
h1 { color: #0b5cad; }
```

**File: `m06-create-images/02-landing-page/Dockerfile`**

```dockerfile
FROM nginx:stable-alpine
COPY site/ /usr/share/nginx/html/
```

**Run in a terminal**

```bash
docker build -t sniplink-landing .
docker run -d --name landing -p 8080:80 sniplink-landing
```

**Run in a terminal**

```bash
curl -s http://localhost:8080 | grep "<h1>"
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
  <h1>SnipLink</h1>
```

**Run in a terminal**

```bash
docker rm -f landing
```
