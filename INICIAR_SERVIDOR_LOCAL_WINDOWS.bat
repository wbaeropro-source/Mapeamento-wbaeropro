@echo off
cd /d "%~dp0"
where py >nul 2>nul
if %errorlevel%==0 (
  start "WB Aero Pro" http://localhost:8000
  py -m http.server 8000
) else (
  where python >nul 2>nul
  if %errorlevel%==0 (
    start "WB Aero Pro" http://localhost:8000
    python -m http.server 8000
  ) else (
    echo Python 3 nao encontrado. Instale Python 3 e tente novamente.
    pause
  )
)
