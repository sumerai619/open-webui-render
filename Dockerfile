# 基于 Open WebUI 官方镜像
FROM ghcr.io/open-webui/open-webui:main

# 复制自定义启动脚本
COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh

# 使用自定义启动脚本
CMD ["/app/start.sh"]
