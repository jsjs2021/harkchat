#!/bin/sh
set -e
: "${UUID:?请在 Choreo 的环境变量里设置 UUID}"
export WS_PATH="${WS_PATH:-/ws}"
# Choreo 根文件系统只读，配置写到 /tmp
envsubst < /opt/xray/config.template.json > /tmp/config.json
exec /opt/xray/xray run -c /tmp/config.json
