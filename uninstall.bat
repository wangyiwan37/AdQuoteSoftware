@echo off
chcp 65001 >nul
echo ========================================
echo     广告报价软件 - 卸载程序
echo ========================================
echo.

echo 警告：此操作将删除以下内容：
echo - 桌面快捷方式
echo - 浏览器中保存的数据（材料、报价等）
echo.
echo 注意：软件文件夹不会被删除
echo.

choice /c YN /m "确定要卸载吗？[Y]是 [N]否"
if %errorlevel% equ 2 (
    echo 取消卸载
    pause
    exit /b 0
)

echo.
echo 正在卸载...

:: 删除桌面快捷方式
set "desktop=%USERPROFILE%\Desktop"
set "shortcut=%desktop%\广告报价软件.bat"

if exist "%shortcut%" (
    del "%shortcut%"
    echo [成功] 已删除桌面快捷方式
) else (
    echo [信息] 未找到桌面快捷方式
)

:: 清理浏览器数据提示
echo.
echo 清理浏览器数据：
echo 如需完全清除软件数据，请手动清理浏览器的本地存储：
echo 1. 打开浏览器开发者工具（F12）
echo 2. 进入Application/存储 标签
echo 3. 清除localhost:8000的本地存储数据
echo.

echo ========================================
echo          卸载完成！
echo ========================================
echo.
echo 软件文件夹保留，如需完全删除请手动删除整个文件夹
echo.
pause