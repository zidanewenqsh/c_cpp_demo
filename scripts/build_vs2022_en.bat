@echo off
REM build_vs2022_en.bat - Windows Visual Studio 2022 Build Script (English)

setlocal EnableDelayedExpansion

echo ==============================================
echo   MyProject - Visual Studio 2022 Build
echo   Library: Release / Demo: Debug-enabled
echo ==============================================
echo.

REM Fixed build type: Release (optimized library, debuggable demo)
set BUILD_TYPE=Release

echo Build Type: %BUILD_TYPE%
echo Note: Demo program configured for debugging with breakpoints
echo.

REM Navigate to project root
cd /d "%~dp0\.."

REM Create build directory
if not exist "build" mkdir build
cd build

echo Configuring CMake...
cmake .. -G "Visual Studio 17 2022" -A x64 -DCMAKE_BUILD_TYPE=%BUILD_TYPE%

if !errorlevel! neq 0 (
    echo ERROR: CMake configuration failed!
    echo Please ensure Visual Studio 2022 is installed with C++ tools
    pause
    exit /b !errorlevel!
)

echo Building project...
cmake --build . --config %BUILD_TYPE% --parallel 4

if !errorlevel! neq 0 (
    echo ERROR: Build failed!
    pause
    exit /b !errorlevel!
)

echo.
echo Build completed successfully!
echo.
echo Build artifacts:
dir /b "bin\%BUILD_TYPE%\*.*" 2>nul

echo.
echo === Debug Instructions ===
echo 1. Open in Visual Studio: build\MyProject.sln
echo 2. Set demo_c as startup project
echo 3. Set breakpoints in demo/main.c
echo 4. Press F5 to start debugging
echo.
echo Or run demo: scripts\run_demo.bat
echo.
pause
