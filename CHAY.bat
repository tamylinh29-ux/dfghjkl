@echo off
cd /d "%~dp0"
if not exist tmp mkdir tmp
set "TEMP=%~dp0tmp"
set "TMP=%~dp0tmp"
if not exist venv\Scripts\python.exe python -m venv venv || goto loi
venv\Scripts\python.exe -m pip install --no-cache-dir -r requirements.txt || goto loi
venv\Scripts\python.exe app.py %*
:loi
pause
