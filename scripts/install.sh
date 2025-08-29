#!/bin/bash
# install.sh - 安装头文件和库文件

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}=========================================="
echo -e "  MyProject - 安装脚本"
echo -e "==========================================${NC}"
echo

# 进入项目根目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR/.."

# 检查构建是否存在
if [ ! -d "build" ]; then
    echo -e "${RED}ERROR: 构建目录未找到！${NC}"
    echo "请先构建项目: ./scripts/build.sh"
    exit 1
fi

cd build

echo -e "${YELLOW}正在安装...${NC}"
# 使用CMakeLists.txt中配置的默认安装前缀（项目根目录下的install文件夹）

if cmake --install .; then
    INSTALL_DIR="$(pwd)/../install"
    echo
    echo -e "${GREEN}✓ 安装完成！${NC}"
    echo "安装位置: $INSTALL_DIR"
    echo
    echo "安装内容:"
    if [ -d "$INSTALL_DIR" ]; then
        find "$INSTALL_DIR" -type f | head -20
        total_files=$(find "$INSTALL_DIR" -type f | wc -l)
        if [ "$total_files" -gt 20 ]; then
            echo "  ... 共 $total_files 个文件"
        fi
    else
        echo "安装目录未创建"
    fi
else
    echo -e "${RED}ERROR: 安装失败！${NC}"
    exit 1
fi