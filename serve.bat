@echo off
echo ============================================
echo  FacultyOS Local Server
echo ============================================
echo.

:: ── Locate Google Chrome ─────────────────────────────────────
set "CHROME="
if exist "C:\Program Files\Google\Chrome\Application\chrome.exe" (
    set "CHROME=C:\Program Files\Google\Chrome\Application\chrome.exe"
)
if not defined CHROME (
    if exist "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe" (
        set "CHROME=C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
    )
)
if not defined CHROME (
    echo [WARN] Chrome not found. Will use system default browser.
    echo.
)

set "URL=http://localhost:8000/FacultyOS_v59_3.html"

:: ── Find a server runtime ────────────────────────────────────
python --version >nul 2>&1
if %errorlevel% == 0 (
    echo [OK] Python found. Starting server...
    echo.
    call :openBrowser
    python -m http.server 8000
    goto end
)

python3 --version >nul 2>&1
if %errorlevel% == 0 (
    echo [OK] Python3 found. Starting server...
    echo.
    call :openBrowser
    python3 -m http.server 8000
    goto end
)

npx --version >nul 2>&1
if %errorlevel% == 0 (
    echo [OK] Node.js found. Starting server...
    echo.
    call :openBrowser
    npx serve -l 8000
    goto end
)

echo [ERROR] No server found.
echo.
echo Please install one of the following:
echo   - Python: https://www.python.org/downloads/
echo     (check "Add Python to PATH" during install)
echo   - Node.js: https://nodejs.org/
echo.
pause
goto end

:: ── Subroutine: open browser via PowerShell (handles spaces cleanly) ──
:openBrowser
echo Opening FacultyOS in Google Chrome...
echo Press Ctrl+C to stop the server.
echo.
if defined CHROME (
    start /b powershell -Command "Start-Sleep 2; Start-Process '%CHROME%' '%URL%'"
) else (
    start /b powershell -Command "Start-Sleep 2; Start-Process '%URL%'"
)
exit /b

:end
