@echo off
chcp 65001 >nul
setlocal

set "REPO=CHEZ0K/minecraft-1.21.1-client"
set "ASSET=CHEZ0K-1.21.1-PrismInstance.zip"
set "URL=https://github.com/%REPO%/releases/latest/download/%ASSET%"
set "TMPZIP=%TEMP%\%ASSET%"
set "DEST=%APPDATA%\PrismLauncher\instances\CHEZ0K-1.21.1"

if not exist "%APPDATA%\PrismLauncher\instances" (
    set "DEST=%CD%\CHEZ0K-1.21.1"
    echo Prism Launcher не найден — распакую в %DEST%
) else (
    echo Найден Prism Launcher: %DEST%
)

echo Скачиваю %ASSET% ...
powershell -NoProfile -Command "$ProgressPreference='Continue'; Invoke-WebRequest -Uri '%URL%' -OutFile '%TMPZIP%'"
if errorlevel 1 (
    echo Ошибка скачивания! Проверь интернет или скачай вручную с Releases.
    pause
    exit /b 1
)

echo Распаковываю в %DEST% ...
if not exist "%DEST%" mkdir "%DEST%"
powershell -NoProfile -Command "Expand-Archive -Path '%TMPZIP%' -DestinationPath '%DEST%' -Force"
del "%TMPZIP%" >nul 2>&1

echo.
echo Готово! Перезапусти Prism Launcher и запусти сборку "CHEZ0K 1.21.1 (NeoForge 21.1.230)".
pause
