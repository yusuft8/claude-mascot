@echo off
setlocal
set "MASCOT_START=%LOCALAPPDATA%\AnimeMascot\Start-Mascot.cmd"
if not exist "%MASCOT_START%" (
  echo Run Install-Claude.cmd first.
  pause
  exit /b 1
)
call "%MASCOT_START%"
