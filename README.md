# vexlo-xray

Xray VLESS+WS node for deployment on Vexlo Cloud's free Starter tier.

## How it works

- Vexlo terminates TLS on `*.vexlo.cloud` and forwards plain HTTP to the container.
- Caddy listens on `$PORT`: `/vless` (WebSocket) is proxied to Xray on `127.0.0.1:10000`; any other path answers `200 ok` (health check).
- Xray runs VLESS+WS (no TLS) on `127.0.0.1:10000`, path `/vless`.

## Required environment variables (set in the Vexlo dashboard)

- `UUID` — the VLESS user id.
- `PORT` — set by Vexlo automatically (defaults to 8080).

## Client (FlClash / v2rayNG)

- Address: `<your-app>.vexlo.cloud`
- Port: 443
- Protocol: VLESS, UUID as set above
- Transport: WebSocket, path `/vless`, TLS on, SNI `<your-app>.vexlo.cloud`
