@echo off
REM build_vs2022.bat - Windows Visual Studio 2022 Build Script

REM 设置UTF-8编码页以正确显示中文
chcp 65001 >nul 2>&1

setlocal EnableDelayedExpansion

echo ==============================================
echo   MyProject - Visual Studio 2022 构建脚本
echo   库: Release模式 / Demo: 支持调试断点
echo ==============================================
echo.

REM 固定构建类型为Release（库优化，demo支持调试）
set BUILD_TYPE=Release

echo Build Type: %BUILD_TYPE%
echo 注意: Demo程序已配置支持调试断点
echo.

REM 进入项目根目录
cd /d "%~dp0\.."

REM 创建构建目录
if not exist "build" mkdir build
cd build

echo 正在配置CMake...
cmake .. -G "Visual Studio 17 2022" -A x64 -DCMAKE_BUILD_TYPE=%BUILD_TYPE%

if !errorlevel! neq 0 (
    echo ERROR: CMake配置失败！
    echo 请确保Visual Studio 2022已安装C++工具
    pause
    exit /b !errorlevel!
)

echo 正在构建项目...
cmake --build . --config %BUILD_TYPE% --parallel 4

if !errorlevel! neq 0 (
    echo ERROR: 构建失败！
    pause
    exit /b !errorlevel!
)

echo.
echo ✓ 构建完成！
echo.
echo 构建产物:
dir /b "bin\%BUILD_TYPE%\*.*" 2>nul

echo.
echo === 调试说明 ===
echo 1. 在Visual Studio中打开: build\MyProject.sln
echo 2. 设置demo_c为启动项目
echo 3. 在demo/main.c中设置断点
echo 4. 按F5开始调试
echo.
echo 或运行演示: scripts\run_demo.bat
echo.
pause