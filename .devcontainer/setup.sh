#!/bin/bash
set -e

echo "🚀 开始设置开发环境..."

# 确保使用正确的用户
if [ "$(whoami)" != "node" ]; then
    echo "⚠️  请以node用户运行此脚本"
    exit 1
fi

# 检查是否在容器内
if [ ! -f /.dockerenv ]; then
    echo "⚠️  请确保在Docker容器内运行此脚本"
    exit 1
fi

echo "📦 安装项目依赖..."
cd /workspace

# 创建package.json如果不存在
if [ ! -f package.json ]; then
    echo "📝 创建package.json..."
    cat > package.json << 'PACKAGE_EOF'
{
  "name": "deepseek-desktop-widget",
  "version": "1.0.0",
  "description": "A macOS-style desktop widget for monitoring DeepSeek API usage",
  "main": "electron/main.js",
  "scripts": {
    "dev": "concurrently \\"npm run dev:react\\" \\"npm run dev:electron\\"",
    "dev:react": "react-scripts start",
    "dev:electron": "wait-on <http://localhost:3000> && cross-env NODE_ENV=development electron .",
    "build": "npm run build:react && npm run build:electron",
    "build:react": "react-scripts build",
    "build:electron": "electron-builder",
    "build:linux": "electron-builder --linux",
    "build:win": "electron-builder --win",
    "pack:all": "npm run build:linux && npm run build:win"
  },
  "keywords": ["deepseek", "desktop", "widget", "electron", "monitoring"],
  "author": "",
  "license": "MIT",
  "dependencies": {},
  "devDependencies": {}
}
PACKAGE_EOF
fi

# 创建package-lock.json如果不存在
if [ ! -f package-lock.json ]; then
    echo "📝 创建package-lock.json..."
    echo "{}" > package-lock.json
fi

echo "🔧 安装核心依赖..."
npm install react react-dom react-scripts typescript @types/node @types/react @types/react-dom

echo "🔧 安装Electron相关..."
npm install electron electron-store @electron/remote

echo "🔧 安装UI库..."
npm install styled-components @types/styled-components framer-motion recharts @types/recharts

echo "🔧 安装开发工具..."
npm install -D concurrently wait-on cross-env electron-builder @types/electron

echo "📁 创建项目结构..."
mkdir -p src/components/{widgets,layout,common}
mkdir -p src/{hooks,stores,services,utils,styles,types}
mkdir -p electron/{platform,utils}
mkdir -p assets/{icons,fonts,themes}
mkdir -p configs scripts

echo "✅ 环境设置完成！"
echo ""
echo "🎉 你现在可以使用以下命令："
echo "  npm run dev        # 启动开发服务器"
echo "  npm run build      # 构建项目"
echo "  code .            # 打开VS Code"
