@echo off
title RAMMap Auto Memory Cleaner
color 0a

:: ==========================
:: CONFIGURATION
:: ==========================
set "RAMMAP_PATH=C:\RAMMap\RAMMap.exe"
set "LOG_FILE=C:\RAMMap\memory_log.txt"

:: --- Time interval configuration ---
set "INTERVAL_DAYS=0"
set "INTERVAL_HOURS=4"
set "INTERVAL_MINUTES=0"
:: (Example: 0 days, 4 hours, 0 minutes)

:: --- Startup delay before first run ---
set "STARTUP_DELAY_MINUTES=1"
:: ==========================


:: --- Verify RAMMap existence ---
if not exist "%RAMMAP_PATH%" (
    echo [ERROR] RAMMap.exe not found at "%RAMMAP_PATH%"
    echo Please verify the path.
    pause
    exit /b
)

echo ==============================================
echo Starting RAMMap Auto Memory Cleaner
echo Will run every %INTERVAL_DAYS%d %INTERVAL_HOURS%h %INTERVAL_MINUTES%m
echo Waiting %STARTUP_DELAY_MINUTES% minute(s) before first cleanup...
echo ==============================================

:: Convert startup delay to seconds and wait
set /a STARTUP_DELAY_SEC=%STARTUP_DELAY_MINUTES%*60
timeout /t %STARTUP_DELAY_SEC% /nobreak >nul

:: Convert interval to total seconds
set /a INTERVAL_SEC=(%INTERVAL_DAYS%*86400)+(%INTERVAL_HOURS%*3600)+(%INTERVAL_MINUTES%*60)

:LOOP
echo [%date% %time%] Clearing system memory...
"%RAMMAP_PATH%" -Ew -Et -Em -Es

:: Log result
echo [%date% %time%] Memory cleared successfully >> "%LOG_FILE%"

:: Wait for next run
timeout /t %INTERVAL_SEC% /nobreak >nul

goto LOOP
