@echo off
TITLE Universal Local Server Launcher
COLOR 0A

echo =========================================
echo    Starting Local Server and Website
echo =========================================
echo.

:: Detect available dependencies and start the server accordingly

:: Check for Node.js (npx)
where npx >nul 2>&1
if %ERRORLEVEL% equ 0 (
    echo [Node.js Detected] Starting server using npx serve...
    start "Local Server (Node.js)" cmd /c npx -y serve -p 3001 .
    goto open_browser
)

:: Check for Python 3
python --version >nul 2>&1
if %ERRORLEVEL% equ 0 (
    echo [Python Detected] Starting HTTP server on port 3001...
    start "Local Server (Python)" cmd /c python -m http.server 3001
    goto open_browser
)

:: Check for PHP
where php >nul 2>&1
if %ERRORLEVEL% equ 0 (
    echo [PHP Detected] Starting built-in PHP server on port 3001...
    start "Local Server (PHP)" cmd /c php -S localhost:3001
    goto open_browser
)

:: If none found
echo.
echo [ERROR] No suitable server environment found!
echo Please install Node.js, Python, or PHP to run this server.
pause
exit /b

:open_browser
echo.
echo Waiting for the server to initialize...
timeout /t 3 /nobreak > nul

echo Opening the website in your default browser...
start http://localhost:3001

echo.
echo Server is running! 
echo Keep the other terminal window open until you are done.
pause
exit /b
