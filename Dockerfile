FROM node:24-bookworm-slim

# python3: QR-code SVG rendering (pure-Python qrcode is vendored in the app)
# curl + unzip: fetch the tagged production source archive during image build
# gosu: fix persistent-volume ownership, then run as unprivileged user
RUN apt-get update \
    && apt-get install -y --no-install-recommends python3 ca-certificates curl unzip gosu \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

ENV NODE_ENV=production \
    HOST=0.0.0.0 \
    PORT=3000 \
    DATA_DIR=/app/data \
    PYTHONDONTWRITEBYTECODE=1

RUN set -eux; \
    URL="https://filebin.net/meattrace123/meat-trace-platform.zip"; \
    curl -fsSL -c /tmp/fb.cookies -o /dev/null "$URL"; \
    curl -fsSL -b /tmp/fb.cookies -o /tmp/source.zip "$URL"; \
    unzip -q /tmp/source.zip -d /tmp/src; \
    cp -a /tmp/src/meat-trace/. /app/; \
    rm -rf /tmp/src /tmp/source.zip /app/tests /app/.github /app/data /app/scripts/seed.js /app/scripts/doc-svg.js /app/start.sh; \
    mkdir -p /app/data/uploads /app/data/qr-cache; \
    useradd --system --uid 10001 --home-dir /app --shell /usr/sbin/nologin meattrace; \
    chown -R meattrace:meattrace /app; \
    chmod 755 /app/docker-entrypoint.sh /app/start-prod.sh /app/scripts/init-prod.js /app/scripts/reset-password.js

EXPOSE 3000
VOLUME ["/app/data"]

ENTRYPOINT ["/app/docker-entrypoint.sh"]
CMD ["sh", "start-prod.sh"]
