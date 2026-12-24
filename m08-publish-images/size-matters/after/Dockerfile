# Same tool, much smaller image.
FROM debian:13-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends qrencode \
 && rm -rf /var/lib/apt/lists/*
ENTRYPOINT ["qrencode", "-t", "ANSIUTF8"]
