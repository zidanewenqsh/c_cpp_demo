@echo off
REM install.bat - Install Headers and Libraries

REM 设置UTF-8编码页以正确显示中文
chcp 65001 >nul 2>&1

echo ==========================================
echo   MyProject - 安装脚本
echo ==========================================
echo.

REM 进入项目根目录
cd /d "%~dp0\.."

REM 检查构建是否存在
if not exist "build" (
    echo ERROR: 构建目录未找到！
    echo 请先构建项目: scripts\build_vs2022.bat
    pause
    exit /b 1
)

cd build

echo 正在安装...
REM 使用CMakeLists.txt中配置的默认安装前缀（项目根目录下的install文件夹）
cmake --install . --config Release

if errorlevel 1 (
    echo ERROR: 安装失败！
    pause
    exit /b 1
)

echo.
echo ✓ 安装完成！
echo 安装位置: %CD%\..\install
echo.
echo 安装内容:
if exist "%CD%\..\install" (
    dir /s /b "%CD%\..\install"
) else (
    echo 安装目录未创建
)
pause