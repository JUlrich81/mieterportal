@echo off
echo ============================================
echo   Mieterinformationssystem - Installation
echo ============================================
echo.

echo [1/2] Installiere Backend-Abhaengigkeiten...
cd /d "%~dp0backend"
call npm install
if errorlevel 1 (
    echo FEHLER: Backend-Installation fehlgeschlagen!
    pause
    exit /b 1
)

echo.
echo [2/2] Installiere Frontend-Abhaengigkeiten...
cd /d "%~dp0frontend"
call npm install
if errorlevel 1 (
    echo FEHLER: Frontend-Installation fehlgeschlagen!
    pause
    exit /b 1
)

echo.
echo ============================================
echo   Installation abgeschlossen!
echo   Starten Sie die App mit: start.bat
echo ============================================
pause
