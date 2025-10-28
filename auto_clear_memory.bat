@echo off
title RAMMap Auto Memory Cleaner
color 0a

set "RAMMAP_PATH=C:\RAMMap\RAMMap.exe"
set "LOG_FILE=C:\RAMMap\memory_log.txt"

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
echo Waiting 1 minute before first cleanup...
echo ==============================================

:: Wait 1 minute before the first run (for system startup stability)
timeout /t 60 /nobreak >nul

:LOOP
echo [%date% %time%] Clearing system memory...
"%RAMMAP_PATH%" -Ew -Et -Em -Es

:: Optional log entry (keeps track of runs)
echo [%date% %time%] Memory cleared successfully >> "%LOG_FILE%"

:: Wait 5 hours (18000 seconds) before next cleanup
timeout /t 18000 /nobreak >nul

:: Repeat indefinitely
goto LOOP
