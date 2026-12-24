# Handling Secrets

**Module 9: Secure Your Images** · Lesson 3 · NEW LESSON

*Pass passwords and tokens to builds and containers without writing them into an image.*

**Run commands from:** `m09-secure-images`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m09-secure-images/build-secret/Dockerfile`](../../../m09-secure-images/build-secret/Dockerfile)
- [`m09-secure-images/compose-secrets/compose.yaml`](../../../m09-secure-images/compose-secrets/compose.yaml)
- [`m09-secure-images/compose-secrets/make-secrets.sh`](../../../m09-secure-images/compose-secrets/make-secrets.sh)

## Code and commands, in lesson order

**Dockerfile snippet**

```dockerfile
FROM debian:13-slim
ARG RELEASE_TOKEN
ENV API_KEY=abc123
COPY id_rsa /root/.ssh/id_rsa
RUN rm /root/.ssh/id_rsa
```

**Run in a terminal**

```bash
docker build --build-arg RELEASE_TOKEN=s3cr3t -t leaky .
docker history --no-trunc leaky
docker inspect --format '{{.Config.Env}}' leaky
```

**File: `m09-secure-images/build-secret/Dockerfile`**

```dockerfile
# syntax=docker/dockerfile:1
FROM debian:13-slim
# The secret is mounted only for this RUN step and is never written to a layer.
RUN --mount=type=secret,id=release_token,env=RELEASE_TOKEN \
    test -n "$RELEASE_TOKEN" \
 && echo "Token received (${#RELEASE_TOKEN} characters); it will not be stored in the image."
CMD ["echo", "Build finished without leaking the token."]
```

**Run in a terminal**

```bash
cd m09-secure-images/build-secret
export RELEASE_TOKEN=my-demo-token
docker build --secret id=release_token,env=RELEASE_TOKEN -t build-secret-demo .
docker history --no-trunc build-secret-demo | grep -c my-demo-token
```

**File: `m09-secure-images/compose-secrets/compose.yaml`**

```yaml
# SnipLink's database and API with the password passed as a secret file, not an environment variable.
name: sniplink-secrets

services:
  db:
    image: postgres:19-alpine
    environment:
      POSTGRES_USER: sniplink
      POSTGRES_DB: sniplink
      POSTGRES_PASSWORD_FILE: /run/secrets/db_password
    secrets: [db_password]
    volumes:
      - db-data:/var/lib/postgresql
      - ../../sniplink/db/init.sql:/docker-entrypoint-initdb.d/01-init.sql:ro
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U sniplink -d sniplink"]
      interval: 5s
      retries: 10

  cache:
    image: redis:8-alpine
    healthcheck:
      test: ["CMD", "redis-cli", "ping"]
      interval: 5s
      retries: 10

  api:
    build:
      context: ../../sniplink/api
      target: prod
    environment:
      DATABASE_URL_FILE: /run/secrets/database_url
      REDIS_URL: redis://cache:6379
    secrets: [database_url]
    ports:
      - "3000:3000"
    depends_on:
      db:
        condition: service_healthy
      cache:
        condition: service_healthy

secrets:
  db_password:
    file: ./secrets/db_password.txt
  database_url:
    file: ./secrets/database_url.txt

volumes:
  db-data:
```

**JavaScript snippet**

```javascript
import { readFileSync } from "node:fs";
import pg from "pg";

// Read the connection string from a secret file when DATABASE_URL_FILE is set,
// so the password never has to sit in an environment variable.
const connectionString = process.env.DATABASE_URL_FILE
  ? readFileSync(process.env.DATABASE_URL_FILE, "utf8").trim()
  : process.env.DATABASE_URL;

export const pool = new pg.Pool({
  connectionString,
  max: 10,
});
```

**File: `m09-secure-images/compose-secrets/make-secrets.sh`**

```bash
#!/bin/sh
# Creates a random database password and the matching connection string as local files.
set -e
mkdir -p secrets
PASSWORD=$(head -c 18 /dev/urandom | base64 | tr -d '/+=')
printf '%s' "$PASSWORD" > secrets/db_password.txt
printf 'postgres://sniplink:%s@db:5432/sniplink' "$PASSWORD" > secrets/database_url.txt
chmod 600 secrets/*.txt
echo "Wrote secrets/db_password.txt and secrets/database_url.txt"
```

**Run in a terminal**

```bash
cd m09-secure-images/compose-secrets
./make-secrets.sh
docker compose up --build -d
curl localhost:3000/healthz
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
{"status":"ok"}
```
