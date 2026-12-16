# Caddy WSS edge image for the Railway deployment (Issue #39).
#
# Pins the same verified Caddy image used by compose.hosted.yml and layers
# the Railway-specific Caddyfile into the image.
#
# On Railway the platform edge terminates trusted TLS and forwards to this
# service's PORT. Caddy runs WITHOUT automatic HTTPS (auto_https off) and
# proxies WebSocket upgrades to the private Strfry service.
#
# The upstream image CMD already runs:
#   caddy run --config /etc/caddy/Caddyfile --adapter caddyfile

FROM caddy@sha256:ba5419d52b77fc3e52d78418342ed27f009d9d36dbae790d12a5dfbbde1b4ab7

COPY local/Caddyfile-railway /etc/caddy/Caddyfile
