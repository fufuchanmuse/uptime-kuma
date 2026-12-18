FROM louislam/uptime-kuma:1
WORKDIR /app
CMD ["sh", "-c", "mkdir -p /app/data/upload /app/data/screenshots && chmod -R 777 /app/data && exec node server/server.js"]



USER node
