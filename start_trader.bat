@echo off
title Reverse Trader
cd /d "%~dp0"
set "EXNESS_MT5_PATH=C:\Program Files\MetaTrader 5\terminal64.exe"
set "PORT=8898"

if exist "%EXNESS_MT5_PATH%" start "" "%EXNESS_MT5_PATH%"

netstat -ano | findstr /R /C:":%PORT% .*LISTENING" >NUL
if not errorlevel 1 (
    start "" "http://127.0.0.1:%PORT%/"
    exit /b 0
)

echo Starting Reverse Trader. Keep this window open while trading.
start "" /min cmd /c "timeout /t 12 /nobreak >NUL & start http://127.0.0.1:%PORT%/"
python server.py
echo The server stopped. Read any error above.
pause
