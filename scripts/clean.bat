@echo off
REM clean.bat - Clean Build Files

REM 设置UTF-8编码页以正确显示中文
chcp 65001 >nul 2>&1

echo =======================================
echo   MyProject - 清理构建文件
echo =======================================
echo.

REM 进入项目根目录
cd /d "%~dp0\.."

REM 检查构建目录是否存在
if not exist "build" (
    echo 没有构建目录 - 已经是干净状态！
    goto :end
)

echo 正在删除构建目录...
rmdir /s /q "build" 2>nul

if exist "build" (
    echo 警告: 构建目录删除不完整，可能有文件被锁定
    echo 请关闭Visual Studio后重试
) else (
    echo ✓ 构建目录删除成功！
)

:end
echo.
echo 清理完成！
pause