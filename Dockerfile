FROM lscr.io/linuxserver/chromium:latest

# Default runtime configuration for Railway
# Set CUSTOM_USER and PASSWORD in Railway Variables (do not hardcode secrets here)
ENV PUID=1000 \
    PGID=1000 \
    TZ=Asia/Kolkata \
    TITLE="Cloud Browser" \
    CHROME_CLI="--disable-dev-shm-usage --no-sandbox"

# KasmVNC HTTP/WebSocket port (Railway handles HTTPS/SSL at the edge)
EXPOSE 3000
