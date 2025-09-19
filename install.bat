@echo off
echo ========================================
echo     Ad Quote Software - Install
echo ========================================
echo.

echo Checking Node.js environment...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js not found!
    echo Please install Node.js: https://nodejs.org/
    echo Run this installer again after installation.
    pause
    exit /b 1
)

echo [SUCCESS] Node.js environment check passed
echo.

echo Installing dependencies...
npm install -g http-server
if %errorlevel% neq 0 (
    echo [WARNING] http-server installation failed, using fallback
)

echo.
echo Creating desktop shortcut...
set "desktop=%USERPROFILE%\Desktop"
set "shortcut=%desktop%\AdQuoteSoftware.bat"
set "currentdir=%~dp0"

echo @echo off > "%shortcut%"
echo cd /d "%currentdir%" >> "%shortcut%"
echo echo Starting Ad Quote Software... >> "%shortcut%"
echo start http://localhost:8000 >> "%shortcut%"
echo npx http-server -p 8000 >> "%shortcut%"

echo [SUCCESS] Desktop shortcut created

echo.
echo ========================================
echo          Installation Complete!
echo ========================================
echo.
echo Usage:
echo 1. Double-click "AdQuoteSoftware.bat" on desktop
echo 2. Or double-click "start.bat" in this folder
echo 3. Software will open in browser automatically
echo.
echo Note: First startup may take a few seconds
echo.
pause