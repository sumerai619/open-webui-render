#!/bin/bash

# 从 Render 环境变量获取端口，如果没有则默认 8080
export PORT=${PORT:-8080}

echo "Starting Open WebUI on 0.0.0.0:$PORT"

# 启动 Open WebUI
cd /app/backend
exec uvicorn open_webui.main:app --host 0.0.0.0 --port $PORT --forwarded-allow-ips='*'
