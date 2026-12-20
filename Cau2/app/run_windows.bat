@echo off
setlocal
cd /d "%~dp0"
set "VENV_PY=..\..\Cau1\ble_scanner\.venv\Scripts\python.exe"
if exist "%VENV_PY%" (
    "%VENV_PY%" ips_desktop.py %*
) else (
    python ips_desktop.py %*
)
