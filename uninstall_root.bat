@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo [1/6] Проверка подключения ADB...
adb get-state >nul 2>&1
if errorlevel 1 (
    echo ОШИБКА: Quest 3S не найден по ADB. Подключи кабель и разреши отладку.
    pause
    exit /b 1
)

echo [2/6] Удаление SukiSU Nova (если установлен)...
adb shell pm uninstall com.sukisu.nova

echo [3/6] Удаление приложения Tiramisu (tir.am.isu)...
adb shell pm uninstall tir.am.isu

echo [4/6] Удаление возможных доп. хвостов (если есть)...
adb shell pm uninstall com.justbytee.tiramisu >nul 2>&1
adb shell pm uninstall me.weishu.kernelsu >nul 2>&1

echo [5/6] Зачистка артефактов Tiramisu в /data/local/tmp (sidequest-* не трогаем)...
adb shell rm -rf /data/local/tmp/.tcmd /data/local/tmp/.tiramisu /data/local/tmp/run-out.txt /data/local/tmp/tiramisu

echo [6/6] Очистка данных Gilla и перезагрузка шлема...
adb shell pm clear com.playgilla.gilla
adb reboot

echo Готово! После перезагрузки (запрос отладки Wi-Fi лучше отменить если запросят) проверь Gilla.
pause