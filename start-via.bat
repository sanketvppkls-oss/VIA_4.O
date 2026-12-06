@echo off
setlocal
cd /d "%~dp0"
node scripts\start-via.mjs
if errorlevel 1 (
  echo.
  echo VIA did not start. Verify Node.js, Python 3 and npm dependencies are installed.
  pause
)
