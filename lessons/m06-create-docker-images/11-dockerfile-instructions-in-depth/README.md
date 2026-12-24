# Dockerfile Instructions in Depth

**Module 6: Create Docker Images** · Lesson 11 · NEW LESSON

*Use the full set of Dockerfile instructions, and choose correctly between RUN forms, ENTRYPOINT, and CMD.*

**Run commands from:** `m06-create-images/06-probe`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m06-create-images/06-probe/probe.sh`](../../../m06-create-images/06-probe/probe.sh)
- [`m06-create-images/06-probe/Dockerfile`](../../../m06-create-images/06-probe/Dockerfile)

## Code and commands, in lesson order

**File: `m06-create-images/06-probe/probe.sh`**

```bash
#!/bin/sh
# Prints facts about the container it runs in, then the arguments it was given.
echo "user:        $(id -un) (uid $(id -u))"
echo "workdir:     $(pwd)"
echo "build ver:   ${PROBE_VERSION}"
echo "greeting:    ${GREETING}"
echo "arguments:   $*"
```

**File: `m06-create-images/06-probe/Dockerfile`**

```dockerfile
# syntax=docker/dockerfile:1
ARG BASE_TAG=13-slim
FROM debian:${BASE_TAG}

ARG PROBE_VERSION=1.0.0
LABEL org.opencontainers.image.title="sniplink-probe" \
      org.opencontainers.image.authors="Mian Basam Ahmad" \
      org.opencontainers.image.version="${PROBE_VERSION}"

RUN useradd --create-home --uid 10001 probe
WORKDIR /opt/probe
COPY --chmod=755 probe.sh ./probe.sh

ENV PROBE_VERSION=${PROBE_VERSION} \
    GREETING="Hello from the probe"

USER probe
HEALTHCHECK --interval=30s --timeout=3s CMD test -x /opt/probe/probe.sh || exit 1
ENTRYPOINT ["/opt/probe/probe.sh"]
CMD ["no", "arguments", "given"]
```

**Run in a terminal**

```bash
docker build -t sniplink-probe .
docker run --rm sniplink-probe
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
user:        probe (uid 10001)
workdir:     /opt/probe
build ver:   1.0.0
greeting:    Hello from the probe
arguments:   no arguments given
```

**Run in a terminal**

```bash
docker build --build-arg PROBE_VERSION=2.0.0 -t sniplink-probe:2.0.0 .
docker run --rm -e GREETING="Hi from docker run" sniplink-probe:2.0.0 one two
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
user:        probe (uid 10001)
workdir:     /opt/probe
build ver:   2.0.0
greeting:    Hi from docker run
arguments:   one two
```
