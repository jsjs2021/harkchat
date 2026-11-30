FROM alpine:3.20

RUN apk add --no-cache ca-certificates curl unzip gettext \
 && curl -fsSL -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
 && mkdir -p /opt/xray && unzip /tmp/xray.zip -d /opt/xray && rm /tmp/xray.zip \
 && chmod +x /opt/xray/xray

COPY config.template.json /opt/xray/config.template.json
COPY entrypoint.sh /entrypoint.sh

# Choreo 要求以 10000-20000 之间的数字 UID 运行
RUN chmod +x /entrypoint.sh \
 && adduser -D -u 10014 choreo \
 && chown -R 10014:10014 /opt/xray

USER 10014
EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
