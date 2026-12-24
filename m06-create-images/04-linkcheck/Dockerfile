FROM debian:13-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends curl ca-certificates \
 && rm -rf /var/lib/apt/lists/*
COPY linkcheck.sh /usr/local/bin/linkcheck
ENV TARGET_URL=https://example.com \
    CHECK_COUNT=3
CMD ["linkcheck"]
