#!/bin/bash
# run_demo.sh - 运行演示程序

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}========================================"
echo -e "  MyProject - Demo 运行脚本"
echo -e "=======================================${NC}"
echo

# 进入项目根目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR/.."

# 查找demo可执行文件
DEMO_PATH=""
for path in "build/bin/demo_c" "build/demo_c"; do
    if [ -f "$path" ]; then
        DEMO_PATH="$path"
        break
    fi
done

# 检查文件是否存在
if [ -z "$DEMO_PATH" ]; then
    echo -e "${RED}ERROR: Demo程序未找到！${NC}"
    echo "请先构建项目: ./scripts/build.sh"
    exit 1
fi

echo -e "${GREEN}✓ 找到Demo程序: $DEMO_PATH${NC}"

# 设置库路径
LIB_DIR="$(dirname "$DEMO_PATH")"
export LD_LIBRARY_PATH="$LIB_DIR:$LD_LIBRARY_PATH"
export DYLD_LIBRARY_PATH="$LIB_DIR:$DYLD_LIBRARY_PATH"

echo -e "${YELLOW}正在运行演示程序...${NC}"
echo
echo "=========================================="

# 运行演示程序
"$DEMO_PATH"

echo "=========================================="
echo
echo -e "${GREEN}✓ Demo运行完成！${NC}"