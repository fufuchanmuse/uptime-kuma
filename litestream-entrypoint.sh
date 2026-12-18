#!/bin/sh
mkdir -p /app/data/upload /app/data/screenshots /app/data/docker-tls 2>/dev/null
if [ -z "$LITESTREAM_BUCKET" ]; then
  exec node server/server.js --port=${PORT:-3001} --host=0.0.0.0 --data-dir=/app/data/
fi
litestream restore -if-db-not-exists -if-replica-exists /app/data/kuma.db
if [ -f /app/data/kuma.db ] && [ ! -f /app/data/db-config.json ]; then
  printf '{"type":"sqlite"}' > /app/data/db-config.json
fi
exec litestream replicate -exec "node server/server.js --port=${PORT:-3001} --host=0.0.0.0 --data-dir=/app/data/"
