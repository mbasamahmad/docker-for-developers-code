# Healthchecks, depends_on, Env Files, and Volumes

**Module 7: Multi-Container Apps with Docker Compose** · Lesson 3 · NEW LESSON

*Make the SnipLink stack start reliably, keep its data, and move secrets out of the Compose file.*

**Run commands from:** `sniplink`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`sniplink/.env.example`](../../../sniplink/.env.example)
- [`sniplink/compose.yaml`](../../../sniplink/compose.yaml)

## Code and commands, in lesson order

**YAML snippet**

```yaml
  db:
    image: postgres:18-alpine
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U sniplink -d sniplink"]
      interval: 5s
      timeout: 3s
      retries: 10

  api:
    depends_on:
      db:
        condition: service_healthy
      cache:
        condition: service_healthy
```

**File: `sniplink/.env.example`**

```text
# Copy this file to .env and change the password before you start the stack.
POSTGRES_PASSWORD=change-me
PUBLIC_BASE_URL=http://localhost:8080
SLUG_LENGTH=7
```

**Run in a terminal**

```bash
cp .env.example .env
docker compose config | grep POSTGRES_PASSWORD
```

**YAML snippet**

```yaml
services:
  db:
    volumes:
      - db-data:/var/lib/postgresql

volumes:
  db-data:
```

**File: `sniplink/compose.yaml`**

```yaml
name: sniplink

services:
  web:
    build: ./web
    ports:
      - "8080:80"
    depends_on:
      api:
        condition: service_healthy
    networks: [public]
    restart: unless-stopped

  api:
    build:
      context: ./api
      target: prod
    environment:
      PORT: "3000"
      DATABASE_URL: postgres://sniplink:${POSTGRES_PASSWORD}@db:5432/sniplink
      REDIS_URL: redis://cache:6379
      PUBLIC_BASE_URL: ${PUBLIC_BASE_URL:-http://localhost:8080}
      SLUG_LENGTH: ${SLUG_LENGTH:-7}
    depends_on:
      db:
        condition: service_healthy
      cache:
        condition: service_healthy
    networks: [public, private]
    restart: unless-stopped
    develop:
      watch:
        - action: sync
          path: ./api/src
          target: /app/src
        - action: rebuild
          path: ./api/package.json

  db:
    image: postgres:18-alpine
    environment:
      POSTGRES_USER: sniplink
      POSTGRES_DB: sniplink
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD:?Set POSTGRES_PASSWORD in .env}
    volumes:
      - db-data:/var/lib/postgresql
      - ./db/init.sql:/docker-entrypoint-initdb.d/01-init.sql:ro
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U sniplink -d sniplink"]
      interval: 5s
      timeout: 3s
      retries: 10
    networks: [private]
    restart: unless-stopped

  cache:
    image: redis:8-alpine
    command: ["redis-server", "--save", "", "--appendonly", "no"]
    healthcheck:
      test: ["CMD", "redis-cli", "ping"]
      interval: 5s
      timeout: 3s
      retries: 10
    networks: [private]
    restart: unless-stopped

  adminer:
    image: adminer:5
    profiles: [tools]
    ports:
      - "8081:8080"
    depends_on: [db]
    networks: [private]

networks:
  public:
  private:

volumes:
  db-data:
```

**Run in a terminal**

```bash
docker compose up -d --build
docker compose ps
```

**Run in a terminal**

```bash
docker compose down      # removes containers and networks, keeps db-data
docker compose up -d
docker compose exec db psql -U sniplink -c "select code, url from links;"
docker compose down -v   # also removes named volumes: the data is gone
```
