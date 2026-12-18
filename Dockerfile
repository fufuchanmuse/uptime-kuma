FROM louislam/uptime-kuma:2
COPY --from=litestream/litestream:latest /usr/local/bin/litestream /usr/local/bin/litestream
COPY litestream.yml /etc/litestream.yml
COPY litestream-entrypoint.sh /usr/local/bin/litestream-entrypoint.sh
WORKDIR /app
RUN chmod +x /usr/local/bin/litestream-entrypoint.sh && mkdir -p /app/data/upload /app/data/screenshots /app/data/docker-tls && chmod -R 777 /app/data
ENV UPTIME_KUMA_DB_TYPE=sqlite
VOLUME /app/data
EXPOSE 3001
HEALTHCHECK NONE
ENTRYPOINT []
CMD ["/bin/sh", "/usr/local/bin/litestream-entrypoint.sh"]
