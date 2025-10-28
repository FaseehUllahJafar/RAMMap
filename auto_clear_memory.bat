@echo off
title RAMMap Auto Memory Cleaner
color 0a

set "RAMMAP_PATH=C:\RAMMap\RAMMap.exe"

:: --- Check if RAMMap exists ---
if not exist "%RAMMAP_PATH%" (
    echo [ERROR] RAMMap.exe not found at "%RAMMAP_PATH%"
    echo Please verify the path.
    pause
    exit /b
)

echo ==============================================
echo Starting RAMMap Auto Memory Cleaner
echo (Will run every 5 hours)
echo ==============================================

:LOOP
echo [%date% %time%] Clearing system memory...

:: Clear memory lists
"%RAMMAP_PATH%" -Ew -Et -Em -Es
echo [%date% %time%] Memory cleared successfully >> "C:\RAMMap\memory_log.txt"

:: Wait 5 hours (18000 seconds)
timeout /t 18000 /nobreak >nul

:: Repeat indefinitely
goto LOOP
