@echo off
cd /d "%~dp0"
echo Starting the MindAR demo on an available localhost port...
python serve_demo.py
echo.
echo The server has stopped.
pause
