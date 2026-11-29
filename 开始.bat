@echo off
chcp 65001 >nul

set "APP_DIR=%~dp0Brave"
set "APP_EXE="

if exist "%APP_DIR%\brave.exe" (
    set "APP_EXE=%APP_DIR%\brave.exe"
    goto :found
)

for /d %%d in ("%APP_DIR%\*") do (
    if exist "%%d\brave.exe" (
        set "APP_EXE=%%d\brave.exe"
        goto :found
    )
)

echo 未找到 brave.exe
pause
exit /b 1

:found
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=New-Object -ComObject WScript.Shell; $l=$s.CreateShortcut('%~dp0Brave.lnk'); $l.TargetPath='%APP_EXE%'; $l.Arguments=''; $l.WorkingDirectory='%~dp0'; $l.IconLocation='%APP_EXE%,0'; $l.Save()"

if exist "%~dp0Brave.lnk" (
    echo 快捷方式创建成功
    echo 指向：%APP_EXE%
    exit /b 0
) else (
    echo 快捷方式创建失败
    pause
    exit /b 1
)
