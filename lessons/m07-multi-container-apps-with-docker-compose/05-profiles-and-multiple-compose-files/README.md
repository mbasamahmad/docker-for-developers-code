# Profiles and Multiple Compose Files

**Module 7: Multi-Container Apps with Docker Compose** · Lesson 5 · NEW LESSON

*Start optional tools only when you need them, and keep production settings in their own file.*

**Run commands from:** `sniplink`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`sniplink/compose.prod.yaml`](../../../sniplink/compose.prod.yaml)

## Code and commands, in lesson order

**YAML snippet**

```yaml
  adminer:
    image: adminer:5
    profiles: [tools]
    ports:
      - "8081:8080"
    depends_on: [db]
    networks: [private]
```

**Run in a terminal**

```bash
docker compose up -d                    # starts web, api, db, and cache
docker compose --profile tools up -d    # also starts adminer
```

**File: `sniplink/compose.prod.yaml`**

```yaml
# Production overrides: use published images, cap resources, rotate logs.
# Use with: docker compose -f compose.yaml -f compose.prod.yaml up -d
services:
  web:
    image: ghcr.io/mian-basam/sniplink-web:${SNIPLINK_VERSION:-1.0.0}
  api:
    image: ghcr.io/mian-basam/sniplink-api:${SNIPLINK_VERSION:-1.0.0}
    deploy:
      resources:
        limits:
          cpus: "0.50"
          memory: 256M
    logging:
      driver: json-file
      options:
        max-size: "10m"
        max-file: "3"
```

**Run in a terminal**

```bash
docker compose -f compose.yaml -f compose.prod.yaml config
docker compose -f compose.yaml -f compose.prod.yaml up -d
```
