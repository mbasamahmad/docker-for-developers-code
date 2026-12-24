# Python

**Module 11: Docker with Common Development Profiles** · Lesson 6 · REFRESHED

*Serve the slug service with Flask and Gunicorn on a slim Python image.*

**Run commands from:** `m11-profiles/python`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m11-profiles/python/slug.py`](../../../m11-profiles/python/slug.py)
- [`m11-profiles/python/app.py`](../../../m11-profiles/python/app.py)
- [`m11-profiles/python/requirements.txt`](../../../m11-profiles/python/requirements.txt)
- [`m11-profiles/python/.dockerignore`](../../../m11-profiles/python/.dockerignore)
- [`m11-profiles/python/Dockerfile`](../../../m11-profiles/python/Dockerfile)

## Code and commands, in lesson order

**File: `m11-profiles/python/slug.py`**

```python
"""SnipLink short codes: SHA-256, first six bytes, base 62, nine digits, cut to length."""
import hashlib

ALPHABET = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
MIN_LENGTH, MAX_LENGTH = 4, 9


def slug(url: str, length: int = 7) -> str:
    if not MIN_LENGTH <= length <= MAX_LENGTH:
        raise ValueError("length must be between 4 and 9")
    n = int.from_bytes(hashlib.sha256(url.encode("utf-8")).digest()[:6], "big")
    digits = ""
    while n:
        n, rem = divmod(n, 62)
        digits = ALPHABET[rem] + digits
    return digits.rjust(MAX_LENGTH, "0")[-length:]
```

**File: `m11-profiles/python/app.py`**

```python
from flask import Flask, jsonify, request, send_from_directory

from slug import slug

app = Flask(__name__, static_folder="static")


@app.get("/")
def index():
    return send_from_directory("static", "index.html")


@app.get("/api/slug")
def api_slug():
    url = request.args.get("url")
    if not url:
        return jsonify(error="the url query parameter is required"), 400
    try:
        length = int(request.args.get("length", 7))
        code = slug(url, length)
    except ValueError:
        return jsonify(error="length must be a number between 4 and 9"), 400
    return jsonify(url=url, code=code, length=length, runtime="python")
```

**File: `m11-profiles/python/requirements.txt`**

```text
flask==3.1.3
gunicorn==27.0.1
```

**File: `m11-profiles/python/.dockerignore`**

```text
__pycache__
*.pyc
.venv
Dockerfile
.dockerignore
```

**File: `m11-profiles/python/Dockerfile`**

```dockerfile
# syntax=docker/dockerfile:1
FROM python:3.15-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /app
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
RUN useradd --create-home --uid 10001 appuser
USER appuser
EXPOSE 8080
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "--workers", "2", "app:app"]
```

**Run in a terminal**

```bash
docker build -t sniplink-python .
docker run --rm -p 8080:8080 sniplink-python
curl "http://localhost:8080/api/slug?url=https://example.com&length=4"
```

**Expected output (IDs, sizes and times will differ on your machine)**

```json
{"code":"VzSQ","length":4,"runtime":"python","url":"https://example.com"}
```
