@echo off
chcp 65001 >nul
cd /d "%~dp0"
call setup.bat
if not errorlevel 1 ".venv\Scripts\python.exe" app.py autostart off
pause
