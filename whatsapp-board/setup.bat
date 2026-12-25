@echo off
cd /d "%~dp0"
if exist ".venv\ready" exit /b 0
echo First run: installing. This can take a minute...
py -3 -c "import sys; sys.exit(sys.version_info < (3, 11))"
if errorlevel 1 goto nopython
py -3 -m venv .venv
if errorlevel 1 goto failed
".venv\Scripts\python.exe" -m pip install --disable-pip-version-check -r requirements.txt
if errorlevel 1 goto failed
echo ok> ".venv\ready"
exit /b 0
:nopython
echo Python 3.11 or newer is required: https://www.python.org/downloads/
exit /b 1
:failed
echo Installation failed. See the error above.
exit /b 1
