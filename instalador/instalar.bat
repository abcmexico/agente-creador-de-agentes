@echo off
setlocal
set "SCRIPT_DIR=%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT_DIR%instalar.ps1" %*
if errorlevel 1 (
  echo.
  echo La instalacion no se pudo completar.
  exit /b 1
)
endlocal

