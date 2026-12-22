# syntax=docker/dockerfile:1

FROM oven/bun:1.5.0 AS build

WORKDIR /app

COPY package.json bun.lock ./
COPY apps/wildmint-front/package.json ./apps/wildmint-front/
COPY apps/wildmint-back/package.json ./apps/wildmint-back/
RUN bun install --frozen-lockfile

COPY apps/wildmint-front ./apps/wildmint-front
RUN bun --filter wildmint-front build

# One executable: the server, SSR, static files and migrations.
COPY apps/wildmint-back ./apps/wildmint-back
RUN bun run --cwd apps/wildmint-back build:bin

# Only glibc, certificates and time zones; no shell, Bun or node_modules. Runs as root, like the
# image before it, so that it can write to database volumes which that image created.
FROM gcr.io/distroless/base-nossl-debian12

ENV NODE_ENV=production
ENV PORT=3000

COPY --from=build /app/apps/wildmint-back/dist/wildmint /wildmint

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
	CMD ["/wildmint", "healthcheck"]

ENTRYPOINT ["/wildmint"]
