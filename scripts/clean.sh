#!/bin/bash
# clean.sh - 清理构建文件

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}======================================="
echo -e "  MyProject - 清理构建文件"
echo -e "=======================================${NC}"
echo

# 进入项目根目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR/.."

# 检查构建目录是否存在
if [ ! -d "build" ]; then
    echo -e "${YELLOW}没有构建目录 - 已经是干净状态！${NC}"
    exit 0
fi

echo -e "${YELLOW}正在删除构建目录...${NC}"

if rm -rf build/; then
    echo -e "${GREEN}✓ 构建目录删除成功！${NC}"
else
    echo -e "${RED}✗ 构建目录删除失败${NC}"
    exit 1
fi

echo
echo -e "${GREEN}✓ 清理完成！${NC}"
echo "重新构建: ./scripts/build.sh"