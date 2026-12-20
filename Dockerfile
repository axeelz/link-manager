FROM oven/bun:1.5.0-slim AS build

WORKDIR /app
ENV NODE_ENV=production

COPY package.json bun.lock ./
RUN bun install --production --frozen-lockfile

COPY src src
COPY web web
COPY migrations migrations

RUN bun compile src/index.ts --minify --asset migrations --asset web/404.html --outfile /server

FROM debian:bookworm-slim
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates wget \
    && rm -rf /var/lib/apt/lists/*
ENV NODE_ENV=production
COPY --from=build /server /server
USER 1000
EXPOSE 3500
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s \
  CMD ["wget", "-qO-", "http://127.0.0.1:3500/api/health"]
CMD ["/server"]
