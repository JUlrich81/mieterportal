@echo off
echo ============================================
echo   Mieterinformationssystem - Start
echo ============================================
echo.

:: Backend starten
echo [1/2] Starte Backend (Port 3001)...
cd /d "%~dp0backend"
if not exist node_modules (
    echo    Installiere Backend-Abhaengigkeiten...
    call npm install
)
start "Backend - Mieterportal" cmd /k "node server.js"

:: Kurze Pause
timeout /t 2 /nobreak > nul

:: Frontend starten
echo [2/2] Starte Frontend (Port 3000)...
cd /d "%~dp0frontend"
if not exist node_modules (
    echo    Installiere Frontend-Abhaengigkeiten...
    call npm install
)
start "Frontend - Mieterportal" cmd /k "npm run dev"

:: Browser öffnen
timeout /t 4 /nobreak > nul
start http://localhost:3000

echo.
echo ============================================
echo   App laeuft unter: http://localhost:3000
echo.
echo   Vermieter:  admin / admin123
echo   Mieter:     mueller / mieter123
echo               schmidt / mieter123
echo ============================================
echo.
pause
