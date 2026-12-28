FROM ghcr.io/xtls/xray-core:26.12.22 AS xray

FROM nginx:1.30.9
LABEL org.opencontainers.image.authors="ifeng <https://t.me/HiaiFeng>"
EXPOSE 80

RUN apt-get update && apt-get install -y --no-install-recommends supervisor && rm -rf /var/lib/apt/lists/*

# UUID خودتان را اینجا بگذارید یا در Doprax به‌صورت متغیر محیطی تنظیم کنید
ENV UUID=""
ENV VMESS_WSPATH=/vmess
ENV VLESS_WSPATH=/vless
ENV XHTTP_PATH=/xhttp

COPY --from=xray /usr/local/bin/xray /usr/local/bin/xray
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf
COPY nginx.conf /etc/nginx/nginx.conf
COPY config.json /etc/xray/config.json
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/supervisord.conf"]
