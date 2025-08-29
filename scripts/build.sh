#!/bin/bash
# build.sh - Unix/Linux 构建脚本

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}=============================================="
echo -e "  MyProject - Unix/Linux 构建脚本"
echo -e "==============================================${NC}"
echo

# 检查参数
BUILD_TYPE="Release"
if [ "$1" = "debug" ] || [ "$1" = "Debug" ]; then
    BUILD_TYPE="Debug"
fi

echo -e "${YELLOW}Build Type: $BUILD_TYPE${NC}"
echo

# 检查基本工具
if ! command -v cmake &> /dev/null; then
    echo -e "${RED}ERROR: CMake 未找到！${NC}"
    echo "请安装CMake: sudo apt-get install cmake"
    exit 1
fi

if ! command -v make &> /dev/null; then
    echo -e "${RED}ERROR: Make 未找到！${NC}"
    echo "请安装build工具: sudo apt-get install build-essential"
    exit 1
fi

echo -e "${GREEN}✓ 工具检查通过${NC}"

# 进入项目根目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR/.."

# 创建构建目录
mkdir -p build
cd build

echo -e "${YELLOW}正在配置CMake...${NC}"
cmake .. -DCMAKE_BUILD_TYPE=$BUILD_TYPE

echo -e "${YELLOW}正在构建项目...${NC}"
make -j$(nproc 2>/dev/null || echo 4)

echo
echo -e "${GREEN}✓ 构建完成！${NC}"
echo
echo "构建产物:"
ls -la bin/ 2>/dev/null || ls -la . | grep -E '\.(so|dylib|exe)$' || echo "未找到构建产物"

echo
echo "运行演示: ./scripts/run_demo.sh"
echo