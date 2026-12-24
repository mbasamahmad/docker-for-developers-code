# syntax=docker/dockerfile:1

# ---- base: shared by the dev and prod targets ----
FROM node:26-alpine AS base
WORKDIR /app
COPY package.json package-lock.json ./

# ---- dev: all dependencies, restarts on file changes ----
FROM base AS dev
ENV NODE_ENV=development
RUN --mount=type=cache,target=/root/.npm npm ci
COPY src ./src
USER node
EXPOSE 3000
CMD ["node", "--watch", "src/server.js"]

# ---- prod: runtime dependencies only, runs as the node user ----
FROM base AS prod
ENV NODE_ENV=production
RUN --mount=type=cache,target=/root/.npm npm ci --omit=dev
COPY src ./src
USER node
EXPOSE 3000
HEALTHCHECK --interval=15s --timeout=3s --start-period=10s --retries=3 \
  CMD ["node", "-e", "fetch('http://127.0.0.1:3000/healthz').then(r => process.exit(r.ok ? 0 : 1)).catch(() => process.exit(1))"]
CMD ["node", "src/server.js"]
