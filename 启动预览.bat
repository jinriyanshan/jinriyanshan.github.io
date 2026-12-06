@echo off
chcp 65001 >nul
cd /d "%~dp0"

set PATH=%~dp0..\tools\go\bin;%~dp0..\tools\dart-sass;%LOCALAPPDATA%\Microsoft\WinGet\Packages\Hugo.Hugo.Extended_Microsoft.Winget.Source_8wekyb3d8bbwe;%PATH%

echo ============================================
echo   燕山旧时光 - 本地预览
echo ============================================
echo.
echo 正在启动，请稍候...
echo 启动后打开浏览器访问: http://127.0.0.1:1313
echo 按 Ctrl+C 可停止预览
echo.

hugo server --bind 127.0.0.1 --port 1313 --disableLiveReload

pause
