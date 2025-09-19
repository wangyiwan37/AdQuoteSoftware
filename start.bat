@echo off
echo ========================================
echo        Ad Quote Software - Starting...
echo ========================================
echo.

echo Checking Node.js environment...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js not found!
    echo Please run install.bat for setup
    pause
    exit /b 1
)

echo [SUCCESS] Environment check passed
echo Starting server...
echo.
echo Software will open in browser automatically
echo Address: http://localhost:8000
echo.
echo Press Ctrl+C to stop server
echo ========================================
echo.

:: Wait 3 seconds then open browser
timeout /t 3 /nobreak >nul
start http://localhost:8000

:: Start HTTP server
npx http-server -p 8000