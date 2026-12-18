FROM louislam/uptime-kuma:2
WORKDIR /app
RUN mkdir -p /app/data/upload /app/data/screenshots /app/data/docker-tls && chmod -R 777 /app/data
VOLUME /app/data
EXPOSE 3001
HEALTHCHECK NONE
ENTRYPOINT []
CMD ["sh", "-c", "mkdir -p /app/data/upload /app/data/screenshots /app/data/docker-tls 2>/dev/null; exec node server/server.js --port=${PORT:-3001} --host=0.0.0.0 --data-dir=/app/data/"]
