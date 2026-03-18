# OpenClaw for fnOS

本仓库提供了适用于飞牛OS的OpenClaw Docker部署方案，支持构建Docker镜像并推送到Docker Hub，然后在任何飞牛OS上直接使用远程镜像部署。

## 本地构建与推送步骤

### 1. 准备工作

**本地机器上安装Docker**：
```bash
# macOS
brew install docker

# Windows
# 下载并安装Docker Desktop

# Linux
sudo apt update && sudo apt install docker.io docker-compose -y
```

### 2. 克隆仓库

```bash
git clone https://github.com/yourusername/openclaw-fnos.git
cd openclaw-fnos
```

### 3. 推送镜像到Docker Hub

运行推送脚本：

```bash
chmod +x push-docker.sh
./push-docker.sh
```

脚本会：
- 提示输入Docker Hub用户名和密码
- 构建Docker镜像
- 推送镜像到Docker Hub
- 显示完整的部署配置

### 4. 获取镜像地址

推送完成后，镜像地址格式为：
```
your-dockerhub-username/openclaw:fnos
```

## 飞牛OS远程部署步骤

### 1. 在飞牛OS上安装Docker

```bash
# 更新系统
apt update && apt upgrade -y

# 安装Docker
apt install docker.io -y

# 安装Docker Compose
apt install docker-compose -y

# 启动Docker服务
systemctl start docker
systemctl enable docker

# 添加当前用户到docker组（可选）
usermod -aG docker $USER
```

### 2. 创建部署配置

在飞牛OS上创建`docker-compose.yml`文件：

```yaml
version: '3.8'

services:
  openclaw:
    image: your-dockerhub-username/openclaw:fnos  # 使用远程镜像
    container_name: openclaw
    ports:
      - "28789:18789"
    volumes:
      - ./openclaw-data:/root/.openclaw            # 数据存放在当前目录
    environment:
      - OPENCLAW_GATEWAY_TOKEN=your-secure-token    # 建议创建.env文件设置
    restart: unless-stopped
    command: openclaw gateway run --allow-unconfigured
    healthcheck:
      test: ["CMD", "wget", "-q", "--spider", "http://localhost:18789/health", "||", "exit", "0"]
      interval: 30s
      timeout: 10s
      retries: 3
      start_period: 10s

volumes:
  openclaw-data:
    external: false  # 禁用外部卷，确保使用当前目录
```

### 3. 启动服务

```bash
# 创建数据目录
mkdir -p openclaw-data
chmod 755 openclaw-data

# 启动服务
docker compose up -d

# 查看服务状态
docker compose ps
```

### 4. 访问控制面板

- 打开浏览器访问：`http://[飞牛OS IP]:28789/`
- 使用`OPENCLAW_GATEWAY_TOKEN`中设置的令牌进行认证

## 配置说明

### 环境变量

主要环境变量：
- `OPENCLAW_GATEWAY_TOKEN` - 访问令牌，建议设置为强密码
- `PORT` - 容器内部端口（默认18789）

### 数据存储

- 所有数据将存储在当前目录的`openclaw-data`文件夹中
- 确保该目录有正确的权限：`chmod 755 ./openclaw-data`

### 首次初始化

首次启动时，系统会自动初始化并创建必要的配置文件。使用`--allow-unconfigured`参数允许在未完全配置的情况下启动服务。

## 故障排查

### 常见问题

1. **Docker服务未运行**
   ```bash
   systemctl start docker
   ```

2. **端口被占用**
   - 修改`docker-compose.yml`中的端口映射

3. **权限问题**
   - 确保当前用户在docker组中
   - 或使用sudo运行Docker命令

4. **数据目录权限**
   ```bash
   chmod 755 ./openclaw-data
   ```

5. **镜像拉取失败**
   - 检查网络连接
   - 确保Docker Hub用户名和镜像名称正确

## 技术支持

- 官方文档：https://docs.openclaw.ai/zh-CN/install/docker
- 飞牛OS官网：https://www.fnnas.com/

## 许可证

MIT License
