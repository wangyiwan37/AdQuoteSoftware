@echo off
echo ========================================
echo      Ad Quote Software - Package Tool
echo ========================================
echo.

set "package_name=AdQuoteSoftware_v1.4_Portable"
set "current_dir=%~dp0"
set "parent_dir=%current_dir%..\"
set "zip_file=%parent_dir%%package_name%.zip"

echo Preparing package files...
echo.

:: Check PowerShell availability
powershell -Command "Get-Command Compress-Archive" >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] System does not support PowerShell compression
    echo Please manually package the following files:
    echo - index.html
    echo - script.js
    echo - styles.css
    echo - install.bat
    echo - start.bat
    echo - README.md
    echo - images folder
    pause
    exit /b 1
)

echo Creating package: %package_name%.zip
echo.

:: Use PowerShell to create package
powershell -Command "$files = @('index.html', 'script.js', 'styles.css', 'install.bat', 'start.bat', 'README.md', 'images'); Compress-Archive -Path $files -DestinationPath '%zip_file%' -Force"

if %errorlevel% equ 0 (
    echo [SUCCESS] Package completed!
    echo.
    echo Package location: %zip_file%
    echo.
    echo Distribution instructions:
    echo 1. Send package to other users
    echo 2. Extract to any folder
    echo 3. Run install.bat to install
    echo 4. Use start.bat to launch software
    echo.
    echo Open folder to view package?
    choice /c YN /m "[Y]Yes [N]No"
    if !errorlevel! equ 1 (
        explorer "%parent_dir%"
    )
) else (
    echo [ERROR] Package failed!
    echo Please check file permissions or package manually
)

echo.
pause