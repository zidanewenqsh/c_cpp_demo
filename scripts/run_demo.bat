@echo off
REM run_demo.bat - Run Demo Program

REM 设置UTF-8编码页以正确显示中文
chcp 65001 >nul 2>&1

echo ========================================
echo   MyProject - Demo 运行脚本
echo ========================================
echo.

REM 进入项目根目录
cd /d "%~dp0\.."

REM 检查构建类型
set BUILD_TYPE=Release
if "%1"=="debug" set BUILD_TYPE=Debug

set "DEMO_PATH=build\bin\%BUILD_TYPE%\demo_c.exe"

REM 检查文件是否存在
if not exist "%DEMO_PATH%" (
    echo ERROR: Demo程序未找到！
    echo 请先构建项目: scripts\build_vs2022.bat
    echo.
    pause
    exit /b 1
)

echo 正在运行演示程序...
echo.
echo ==========================================

REM 运行演示程序
"%DEMO_PATH%"

echo ==========================================
echo.
echo Demo运行完成！
pause