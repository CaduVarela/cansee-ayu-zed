@echo off
setlocal enabledelayedexpansion

set ZED_PATH=%APPDATA%\Zed
set EXT_DIR=%ZED_PATH%\extensions

if not exist "%EXT_DIR%" mkdir "%EXT_DIR%"

for /d %%D in (..\*) do (
    if "%%~nD"=="cansee-ayu-zed" (
        xcopy "%%D" "%EXT_DIR%\cansee-ayu-zed" /E /I /Y >nul
        goto :done
    )
)

echo Folder not found. Copy cansee-ayu-zed to %%APPDATA%%\Zed\extensions\ manually.
pause
exit /b 1

:done
echo Installed. Restart Zed and select "Cansee Ayu" in Settings.
pause
