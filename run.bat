@echo off
title DS TUTOR - Smart DS Tutor
cd /d %~dp0
echo Starting DS TUTOR locally (offline, no internet needed)...
where python >nul 2>nul
if %errorlevel%==0 (
  start "" http://127.0.0.1:8765/index.html
  python -m http.server 8765
) else (
  where py >nul 2>nul
  if %errorlevel%==0 (
    start "" http://127.0.0.1:8765/index.html
    py -m http.server 8765
  ) else (
    echo Python not found - opening index.html directly.
    start "" index.html
  )
)
