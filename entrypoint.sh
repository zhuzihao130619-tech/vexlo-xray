#!/bin/sh
set -e
PORT=${PORT:-8080}
if [ -z "$UUID" ]; then
  echo "ERROR: UUID env var is required" >&2
  exit 1
fi
export PORT
mkdir -p /etc/xray
cat > /etc/xray/config.json <<EOF
{
  "log": {"loglevel": "warning"},
  "inbounds": [
    {
      "port": 10000,
      "listen": "127.0.0.1",
      "protocol": "vless",
      "settings": {
        "clients": [{"id": "$UUID"}],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": {"path": "/vless"}
      }
    }
  ],
  "outbounds": [{"protocol": "freedom"}]
}
EOF
/usr/local/bin/xray run -config /etc/xray/config.json &
exec /usr/local/bin/caddy run --config /etc/caddy/Caddyfile --adapter caddyfile
