@echo off
setlocal
rem Asks for admin rights if not already elevated.
net session >nul 2>&1 || (powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs" & exit /b)

echo Installing Firefox (skipped if already installed)...
winget install -e --id Mozilla.Firefox --accept-package-agreements --accept-source-agreements --silent

set "FF=%ProgramFiles%\Mozilla Firefox"
if not exist "%FF%\firefox.exe" set "FF=%ProgramFiles(x86)%\Mozilla Firefox"
if not exist "%FF%\firefox.exe" (
  echo.
  echo Firefox was not found after install. Install it from mozilla.org, then run this again.
  pause & exit /b 1
)

mkdir "%FF%\distribution" 2>nul
copy /y "%~dp0policies.json" "%FF%\distribution\policies.json" >nul || (echo Could not write policies.json & pause & exit /b 1)

echo.
echo Done. Open Firefox: uBlock Origin installs itself on first launch (needs internet).
echo Use Firefox for YouTube. Other browsers are not changed.
pause
