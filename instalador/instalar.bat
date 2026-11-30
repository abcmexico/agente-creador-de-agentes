@echo off
setlocal
set "SCRIPT_DIR=%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT_DIR%instalar.ps1" %*
if errorlevel 1 (
  echo.
  echo La instalacion no se pudo completar.
  pause
  exit /b 1
)
echo.
echo La instalacion termino. Puedes cerrar esta ventana.
pause
endlocal

