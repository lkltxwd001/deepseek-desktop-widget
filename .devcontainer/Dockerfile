FROM mcr.microsoft.com/devcontainers/javascript-node:20

# 1. 切换为阿里云镜像源 (针对新版 Debian)
# 这能极速提升 apt-get update 的下载速度
USER root
RUN sed -i 's/deb.debian.org/mirrors.aliyun.com/g' /etc/apt/sources.list.d/debian.sources \
    && sed -i 's/security.debian.org/mirrors.aliyun.com/g' /etc/apt/sources.list.d/debian.sources

# 避免apt安装时交互式提示
ENV DEBIAN_FRONTEND=noninteractive

# 2. 安装系统依赖
RUN apt-get update && apt-get install -y \
    libgtk-3-0 \
    libnss3 \
    libatk-bridge2.0-0 \
    libdrm2 \
    libxkbcommon0 \
    libxss1 \
    libgbm1 \
    libasound2 \
    libxshmfence1 \
    xvfb \
    && rm -rf /var/lib/apt/lists/*

# 设置npm全局安装目录权限
RUN mkdir -p /home/node/.npm-global \
    && chown -R node:node /home/node/.npm-global \
    && echo 'export PATH=/home/node/.npm-global/bin:$PATH' >> /home/node/.bashrc

# 3. 配置用户环境与 NPM 换源
USER node
# 切换为国内阿里云/淘宝 NPM 镜像
RUN npm config set registry https://registry.npmmirror.com

ENV PATH=/home/node/.npm-global/bin:$PATH
ENV NPM_CONFIG_PREFIX=/home/node/.npm-global

# 4. 安装全局工具 (由于换了源，速度会快很多)
RUN npm install -g \
    electron \
    electron-builder \
    concurrently \
    wait-on \
    cross-env

# 设置工作目录
WORKDIR /workspace

# 设置开发环境变量
ENV DISPLAY=:99
ENV ELECTRON_DISABLE_SANDBOX=1
ENV NODE_ENV=development