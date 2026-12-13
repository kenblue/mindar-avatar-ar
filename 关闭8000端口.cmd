@echo off
setlocal
cd /d "%~dp0"
if not exist ".mindar-server.pid" goto not_running
set /p SERVER_PID=<".mindar-server.pid"
if not defined SERVER_PID goto not_running
echo Stopping MindAR demo server, PID %SERVER_PID%...
taskkill /PID %SERVER_PID% /F >nul 2>&1
if errorlevel 1 (
  echo The server process was not running.
) else (
  echo MindAR demo server stopped.
)
del ".mindar-server.pid" >nul 2>&1
pause
exit /b

:not_running
echo No MindAR demo server is running from this folder.
pause
endlocal
