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
