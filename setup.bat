@echo off
setlocal
title BSAO Pantry Tracker Installer

cd /d "%~dp0"

echo ==========================================
echo       BSAO PANTRY TRACKER
echo          AUTOMATED SETUP
echo ==========================================
echo.

:: Check that app.py exists
if not exist "app.py" (
    echo ERROR: app.py was not found.
    echo Place setup.bat in the main project folder.
    pause
    exit /b 1
)

:: Check whether Python is installed
echo Checking for Python...

py --version >nul 2>&1

if errorlevel 1 (
    echo Python is not installed.
    echo.

    :: Check Windows Package Manager
    where winget >nul 2>&1

    if errorlevel 1 (
        echo ERROR: Windows Package Manager is unavailable.
        echo Please install Python manually from python.org.
        pause
        exit /b 1
    )

    echo Installing Python 3.12...

    winget install --id Python.Python.3.12 -e --accept-package-agreements --accept-source-agreements

    echo.
    echo Python installation requested.
    echo Close this window and run setup.bat again.
    pause
    exit /b 0
)

echo Python detected!
py --version
echo.

:: Ensure pip is available
echo Preparing package installer...

py -m ensurepip --upgrade

if errorlevel 1 (
    echo ERROR: Could not initialize pip.
    pause
    exit /b 1
)

:: Install project dependencies
echo.
echo Installing BSAO dependencies...

py -m pip install -r requirements.txt

if errorlevel 1 (
    echo ERROR: Dependency installation failed.
    pause
    exit /b 1
)

:: Launch application
echo.
echo ==========================================
echo       STARTING BSAO PANTRY TRACKER
echo ==========================================
echo.

py -m streamlit run app.py

pause