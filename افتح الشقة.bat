@echo off
REM Opens the flat 3D page locally (no artifact needed). Keep the small server window open while viewing.
cd /d "%~dp0"
start "Shaqqa local server" /min python -m http.server 8765
timeout /t 2 /nobreak >nul
start "" "http://localhost:8765/index.html"
