FROM node:24-slim
RUN npm install -g openclaw@latest
RUN openclaw config set gateway.trustedProxies '["0.0.0.0/0"]' && \
    openclaw config set gateway.controlUi.allowedOrigins '["*"]' && \
    openclaw config set gateway.controlUi.dangerouslyDisableDeviceAuth true
EXPOSE 8080
CMD ["openclaw", "gateway", "--port", "8080", "--bind", "lan", "--token", "mysecret123", "--allow-unconfigured"]
