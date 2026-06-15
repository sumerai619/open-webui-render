# Open WebUI Render 部署

这是一个为 Render.com 平台优化的 Open WebUI 部署配置。

## 部署步骤

### 1. 创建 GitHub 仓库

1. 在 GitHub 上创建一个新仓库（如 `open-webui-render`）
2. 将本目录的所有文件推送到该仓库

```bash
cd /d/Project/open-webui-render
git init
git add .
git commit -m "Initial commit: Open WebUI for Render"
git branch -M main
git remote add origin https://github.com/你的用户名/open-webui-render.git
git push -u origin main
```

### 2. 在 Render 上部署

1. 访问 https://render.com
2. 点击 "New +" → "Web Service"
3. 选择 "Build and deploy from a Git repository"
4. 连接你的 GitHub 账号并选择刚创建的仓库
5. Render 会自动检测到 `render.yaml` 配置文件
6. 点击 "Apply" 确认配置
7. 等待部署完成（2-5 分钟）

### 3. 访问你的 Open WebUI

部署完成后，Render 会提供一个 URL，如：
```
https://open-webui-xxx.onrender.com
```

## 文件说明

- **Dockerfile**: 基于官方镜像，添加自定义启动脚本
- **start.sh**: 启动脚本，适配 Render 的动态端口分配
- **render.yaml**: Render 平台配置文件

## 环境变量配置（可选）

部署后可以在 Render Dashboard → Environment 添加：

### 连接 OpenAI API
```
OPENAI_API_KEY=sk-xxxxx
```

### 连接其他 API（如 DeepSeek）
```
OPENAI_API_KEY=your-api-key
OPENAI_API_BASE_URL=https://api.deepseek.com/v1
```

## 注意事项

- 免费版会在 15 分钟无活动后休眠
- 首次访问休眠后的服务需要等待 30-60 秒唤醒
- 数据会持久化保存

## 故障排查

如果部署失败，检查 Render 的 Logs 标签查看详细错误信息。
