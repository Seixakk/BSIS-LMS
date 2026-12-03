@echo off
setlocal
cd /d "%~dp0"
set "DB_ENGINE=sqlite"
if not exist ".venv\Scripts\python.exe" (
    echo Python environment missing. Follow the setup instructions in README.md.
    exit /b 1
)
".venv\Scripts\python.exe" manage.py check
if errorlevel 1 exit /b 1
".venv\Scripts\python.exe" manage.py makemigrations --check --dry-run
if errorlevel 1 exit /b 1
".venv\Scripts\python.exe" manage.py test --noinput
if errorlevel 1 exit /b 1
if /i "%~1"=="browser" (
    ".venv\Scripts\python.exe" manage.py test verification.browser_process_check verification.browser_access_check verification.browser_check verification.browser_admin_alert_check --noinput
    if errorlevel 1 exit /b 1
)
echo All requested checks passed.
exit /b 0
