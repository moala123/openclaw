FROM node:24-slim

ENV NODE_OPTIONS="--max-old-space-size=450"

RUN npm install -g openclaw@latest

RUN openclaw config set gateway.trustedProxies '["100.64.0.0/10", "127.0.0.1"]' && \
    openclaw config set gateway.controlUi.allowedOrigins '["*"]' && \
    openclaw config set gateway.controlUi.dangerouslyDisableDeviceAuth true

EXPOSE 8080

CMD ["openclaw", "gateway", "--port", "8080", "--bind", "lan", "--token", "mysecret123", "--allow-unconfigured"]

