FROM alpine:3.20
RUN apk add --no-cache curl ca-certificates && \
    curl -fsSL -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/v26.11.9/Xray-linux-64.zip && \
    unzip -o /tmp/xray.zip -d /usr/local/bin/ && \
    chmod +x /usr/local/bin/xray && \
    rm /tmp/xray.zip
CMD ["/bin/sh", "-c", "printf \"%s\" \"$XRAY_CONFIG\" > /tmp/config.json && exec /usr/local/bin/xray -config /tmp/config.json"]
