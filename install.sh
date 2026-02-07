#!/bin/bash
#
# Kimi Context - 一键安装脚本
#

set -e

REPO_URL="https://github.com/kissingwolf/kimi-context"
RAW_URL="https://raw.githubusercontent.com/kissingwolf/kimi-context/main"
INSTALL_DIR="${HOME}/bin"

echo "🚀 安装 Kimi Context..."
echo ""

# 检测操作系统
detect_os() {
    case "$(uname -s)" in
        Darwin) echo "macos" ;;
        Linux) echo "linux" ;;
        CYGWIN*|MINGW*|MSYS*) echo "windows" ;;
        *) echo "unknown" ;;
    esac
}

OS=$(detect_os)

if [ "$OS" = "unknown" ]; then
    echo "❌ 不支持的操作系统"
    exit 1
fi

echo "📦 检测到的操作系统: $OS"

# 创建安装目录
mkdir -p "$INSTALL_DIR"

# 下载脚本
echo "⬇️  下载 kimi-context..."
if command -v curl &> /dev/null; then
    curl -fsSL "${RAW_URL}/kimi-context" -o "${INSTALL_DIR}/kimi-context"
elif command -v wget &> /dev/null; then
    wget -q "${RAW_URL}/kimi-context" -O "${INSTALL_DIR}/kimi-context"
else
    echo "❌ 需要 curl 或 wget"
    exit 1
fi

chmod +x "${INSTALL_DIR}/kimi-context"

# 检查 PATH
if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo ""
    echo "⚠️  请手动将以下路径添加到 ~/.zshrc 或 ~/.bashrc:"
    echo "   export PATH=\"\$PATH:$INSTALL_DIR\""
    echo ""
    echo "然后运行: source ~/.zshrc"
fi

echo ""
echo "✅ Kimi Context 安装成功!"
echo ""
echo "📋 快速开始:"
echo "   cd your-project"
echo "   kimi-context -i    # 初始化"
echo "   kimi-context       # 复制上下文"
echo ""
echo "📖 查看帮助: kimi-context --help"
echo ""
