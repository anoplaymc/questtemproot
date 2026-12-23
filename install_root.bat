@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo [1/4] Проверка подключения ADB...
adb get-state >nul 2>&1
if errorlevel 1 (
    echo ОШИБКА: Quest 3S не найден по ADB. Подключи кабель и разреши отладку.
    pause
    exit /b 1
)

if not exist "tiramisu_app.apk" (
    echo ОШИБКА: Не найден tiramisu_app.apk в папке platform-tools.
    pause
    exit /b 1
)

echo [2/4] Установка приложения Tiramisu...
adb install -r "tiramisu_app.apk"
if errorlevel 1 (
    echo ОШИБКА: Не удалось установить tiramisu_app.apk.
    pause
    exit /b 1
)

if exist "tiramisu_backup" (
    echo [3/4] Загрузка бинарника tiramisu в /data/local/tmp...
    adb push "tiramisu_backup" /data/local/tmp/tiramisu
    adb shell chmod 755 /data/local/tmp/tiramisu
) else (
    echo [3/4] Файл tiramisu_backup не найден — пропускаю push (приложение само докачает/подготовит при запуске).
)

echo [4/4] Готово! Можешь запускать Tiramisu на шлеме для temp root.
pause