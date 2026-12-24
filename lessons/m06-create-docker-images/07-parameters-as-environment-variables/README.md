# Parameters as Environment Variables

**Module 6: Create Docker Images** · Lesson 7 · REFRESHED

*Make one image behave differently in each run by reading settings from environment variables.*

**Run commands from:** `m06-create-images/04-linkcheck`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m06-create-images/04-linkcheck/linkcheck.sh`](../../../m06-create-images/04-linkcheck/linkcheck.sh)
- [`m06-create-images/04-linkcheck/Dockerfile`](../../../m06-create-images/04-linkcheck/Dockerfile)

## Code and commands, in lesson order

**File: `m06-create-images/04-linkcheck/linkcheck.sh`**

```bash
#!/bin/sh
# Checks a URL a few times and prints the HTTP status and response time of each try.
TARGET_URL="${TARGET_URL:-https://example.com}"
CHECK_COUNT="${CHECK_COUNT:-3}"

echo "Checking ${TARGET_URL} ${CHECK_COUNT} times"
i=1
while [ "$i" -le "$CHECK_COUNT" ]; do
  curl --silent --output /dev/null --max-time 10 \
       --write-out "try $i: status %{http_code} in %{time_total}s\n" "$TARGET_URL"
  i=$((i + 1))
  sleep 1
done
```

**File: `m06-create-images/04-linkcheck/Dockerfile`**

```dockerfile
FROM debian:13-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends curl ca-certificates \
 && rm -rf /var/lib/apt/lists/*
COPY linkcheck.sh /usr/local/bin/linkcheck
ENV TARGET_URL=https://example.com \
    CHECK_COUNT=3
CMD ["linkcheck"]
```

**Run in a terminal**

```bash
docker build -t sniplink-linkcheck .
docker run --rm sniplink-linkcheck
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
Checking https://example.com 3 times
try 1: status 200 in 0.183412s
try 2: status 200 in 0.091377s
try 3: status 200 in 0.088150s
```

**Run in a terminal**

```bash
docker run --rm -e TARGET_URL=https://docs.docker.com -e CHECK_COUNT=1 sniplink-linkcheck
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
Checking https://docs.docker.com 1 times
try 1: status 200 in 0.247905s
```

**Run in a terminal**

```bash
printf 'TARGET_URL=https://www.educative.io\nCHECK_COUNT=2\n' > linkcheck.env
docker run --rm --env-file linkcheck.env sniplink-linkcheck
```
