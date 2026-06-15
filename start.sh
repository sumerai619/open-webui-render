#!/bin/bash

# 从 Render 环境变量获取端口，如果没有则默认 8080
export PORT=${PORT:-8080}
export HOST=0.0.0.0

echo "Starting Open WebUI on $HOST:$PORT"

# 使用 Open WebUI 的官方启动方式
exec bash /app/backend/start.sh
