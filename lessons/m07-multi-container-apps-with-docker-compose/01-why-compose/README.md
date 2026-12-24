# Why Compose?

**Module 7: Multi-Container Apps with Docker Compose** · Lesson 1 · NEW LESSON

*Learn why multi-container apps need a tool like Docker Compose.*

**Run commands from:** `any folder (repository root is fine)`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker network create sniplink-private
docker volume create sniplink-db-data
docker run -d --name db --network sniplink-private \
  -e POSTGRES_USER=sniplink -e POSTGRES_DB=sniplink -e POSTGRES_PASSWORD=change-me \
  -v sniplink-db-data:/var/lib/postgresql postgres:18-alpine
docker run -d --name cache --network sniplink-private redis:8-alpine
docker build -t sniplink-api ./api
docker run -d --name api --network sniplink-private -p 3000:3000 \
  -e DATABASE_URL=postgres://sniplink:change-me@db:5432/sniplink \
  -e REDIS_URL=redis://cache:6379 sniplink-api
```

**Run in a terminal**

```bash
docker compose version
```
