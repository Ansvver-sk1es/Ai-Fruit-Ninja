@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ===== AI Fruit Ninja =====
echo Server is starting... (keep this window open while playing, close it to stop)
start "" cmd /c "timeout /t 2 >nul & start http://localhost:8000/index.html"
where python >nul 2>nul
if %errorlevel%==0 (
  python -m http.server 8000
  goto end
)
where py >nul 2>nul
if %errorlevel%==0 (
  py -m http.server 8000
  goto end
)
echo.
echo Python not found. Install it from https://www.python.org/downloads/
echo and tick "Add python.exe to PATH" during installation.
:end
pause
