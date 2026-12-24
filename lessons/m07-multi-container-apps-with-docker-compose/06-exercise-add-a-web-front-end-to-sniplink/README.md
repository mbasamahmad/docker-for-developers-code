# Exercise: Add a Web Front End to SnipLink

**Module 7: Multi-Container Apps with Docker Compose** · Lesson 6 · NEW LESSON

*Add an nginx service that serves SnipLink's web page and forwards API calls.*

**Run commands from:** `sniplink`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**YAML snippet**

```yaml
name: sniplink

services:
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

networks:
  public:
  private:

volumes:
  db-data:
```

**Run in a terminal**

```bash
docker compose up -d --build
curl -s -X POST http://localhost:8080/api/links \
  -H "Content-Type: application/json" \
  -d '{"url": "https://docs.docker.com/compose/"}'
curl -i http://localhost:8080/r/0AQvtID
```
