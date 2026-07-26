@echo off
rem Starts the World Flags Explorer with a tiny local web server so that
rem embedded YouTube videos play inside the app (YouTube blocks file:// pages).
cd /d "%~dp0"
set PORT=8123

rem Try the Python launcher, then python, then Node's npx as fallback
where py >nul 2>nul
if %errorlevel%==0 (
  start "" http://localhost:%PORT%/
  py -3 -m http.server %PORT%
  goto :eof
)
where python >nul 2>nul
if %errorlevel%==0 (
  start "" http://localhost:%PORT%/
  python -m http.server %PORT%
  goto :eof
)
where npx >nul 2>nul
if %errorlevel%==0 (
  start "" http://localhost:%PORT%/
  npx --yes http-server -p %PORT% -c-1 .
  goto :eof
)

echo Could not find Python or Node on this computer.
echo Install Python from https://www.python.org/downloads/ and run this file again.
pause
