# syntax=docker/dockerfile:1
FROM ghcr.io/xtls/xray-core:latest AS xray-src
FROM alpine:3.20
RUN apk add --no-cache ca-certificates curl
# Caddy v2.11.9 (reverse proxy: /vless -> Xray, / -> 200 ok for health checks)
ARG CADDY_VERSION=2.11.9
RUN curl -L -o /tmp/caddy.tar.gz "https://github.com/caddyserver/caddy/releases/download/v${CADDY_VERSION}/caddy_${CADDY_VERSION}_linux_amd64.tar.gz" \
    && tar -xzf /tmp/caddy.tar.gz -C /usr/local/bin/ caddy \
    && rm /tmp/caddy.tar.gz \
    && chmod +x /usr/local/bin/caddy
COPY --from=xray-src /usr/local/bin/xray /usr/local/bin/xray
COPY Caddyfile /etc/caddy/Caddyfile
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh /usr/local/bin/xray
EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
