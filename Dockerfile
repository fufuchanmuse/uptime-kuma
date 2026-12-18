FROM louislam/uptime-kuma:1
RUN mkdir -p /app/data/upload && chmod -R 777 /app/data
CMD ["sh", "-c", "mkdir -p /app/data/upload && exec node server/server.js"]
