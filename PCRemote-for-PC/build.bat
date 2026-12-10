@echo off
setlocal
REM Builds PCRemote.exe. Just double-click this file.
REM If Python isn't installed, it installs it for you (with winget, built into Windows 10/11).

set "PY=python"
%PY% --version >nul 2>&1
if errorlevel 1 (
    set "PY=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
)
"%PY%" --version >nul 2>&1
if errorlevel 1 (
    echo Python not found - installing it now, please wait...
    winget install -e --id Python.Python.3.12 --scope user --silent --accept-package-agreements --accept-source-agreements
    set "PY=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
)
"%PY%" --version >nul 2>&1
if errorlevel 1 (
    echo.
    echo Could not install Python automatically.
    echo Install it from https://www.python.org/downloads/ ^(tick "Add Python to PATH"^), then run this again.
    pause
    exit /b 1
)

echo Building PCRemote.exe ...
"%PY%" -m pip install --quiet --upgrade pip
"%PY%" -m pip install --quiet -r "%~dp0requirements.txt"
cd /d "%~dp0"
"%PY%" -m PyInstaller --noconfirm --onefile --noconsole --name PCRemote pc_remote.py
if errorlevel 1 (
    echo Build failed - see the messages above.
    pause
    exit /b 1
)
copy /y dist\PCRemote.exe PCRemote.exe >nul
echo.
echo Done! PCRemote.exe is now in this folder. Double-click it to install and get your code.
start "" explorer /select,"%~dp0PCRemote.exe"
pause
