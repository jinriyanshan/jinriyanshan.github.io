@echo off
chcp 65001 >nul
cd /d "%~dp0"

set PATH=%~dp0..\tools\go\bin;%~dp0..\tools\dart-sass;%LOCALAPPDATA%\Microsoft\WinGet\Packages\Hugo.Hugo.Extended_Microsoft.Winget.Source_8wekyb3d8bbwe;%PATH%

echo ============================================
echo   燕山旧时光 - 一键构建
echo ============================================
echo.

hugo --cleanDestinationDir --minify --destination public

if %errorlevel% equ 0 (
    echo.
    echo 构建成功！生成的静态文件在 public 文件夹
    echo 可以直接把 public 文件夹部署到网站托管平台
) else (
    echo.
    echo 构建失败，请把上面的报错信息发给 AI 助手
)

pause
