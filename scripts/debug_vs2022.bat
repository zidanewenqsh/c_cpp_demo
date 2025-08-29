@echo off
REM debug_vs2022.bat - Debug Demo Program in Visual Studio 2022

REM 设置UTF-8编码页以正确显示中文
chcp 65001 >nul 2>&1

setlocal EnableDelayedExpansion

echo ==============================================
echo   MyProject - Visual Studio 调试脚本
echo ==============================================
echo.

REM 进入项目根目录
cd /d "%~dp0\.."

REM 检查是否已构建
if not exist "build\MyProject.sln" (
    echo Visual Studio项目文件未找到，正在构建...
    call scripts\build_vs2022.bat
    if !errorlevel! neq 0 (
        echo 构建失败，无法启动调试
        pause
        exit /b 1
    )
)

echo 正在启动Visual Studio 2022进行调试...
start "" "build\MyProject.sln"

echo.
echo === Visual Studio 调试说明 ===
echo.
echo 1. 等待Visual Studio完全加载
echo.
echo 2. 设置demo_c为启动项目:
echo    右键"demo_c"项目 → "设为启动项目"
echo.
echo 3. 设置断点:
echo    - 打开demo/main.c
echo    - 在需要的行号左侧点击设置断点
echo    - 建议在main函数开头设置断点
echo.
echo 4. 开始调试:
echo    - 按F5或点击"开始调试"按钮
echo    - 程序会在断点处暂停
echo    - 使用F10(逐过程)、F11(逐语句)进行调试
echo.
echo 5. 查看变量:
echo    - 鼠标悬停查看变量值
echo    - 使用"监视"窗口添加变量
echo    - 使用"局部变量"窗口查看当前作用域
echo.
echo Visual Studio已启动，请按照上述步骤进行调试
echo.
pause
