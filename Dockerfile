FROM node:24-slim

# 1. تثبيت أداة curl و Tailscale
RUN apt-get update && apt-get install -y curl && \
    curl -fsSL https://tailscale.com | sh && \
    rm -rf /var/lib/apt/lists/*

# 2. تثبيت OpenClaw وضبط الذاكرة
ENV NODE_OPTIONS="--max-old-space-size=380"
ENV UV_THREADPOOL_SIZE=2
RUN npm install -g openclaw@latest

# 3. ضبط إعدادات OpenClaw لتقبل اتصال Tailscale Serve
RUN openclaw config set gateway.bind loopback && \
    openclaw config set gateway.trustedProxies '["127.0.0.1", "::1"]' && \
    openclaw config set gateway.controlUi.allowedOrigins '["*"]' && \
    openclaw config set gateway.controlUi.dangerouslyDisableDeviceAuth true && \
    openclaw config set plugins.entries.memory-core.enabled false

# 4. تشغيل Tailscale و OpenClaw معاً عند إقلاع الحاوية
CMD ["bash", "-c", "tailscaled --tun=userspace-networking --socks5-server=localhost:1055 & sleep 3 && tailscale up --authkey=${TAILSCALE_AUTHKEY} --hostname=openclaw-cloud && tailscale serve --bg 8080 && openclaw gateway --port 8080 --bind loopback --token mysecret123 --allow-unconfigured"]



