@echo off
rem Windows: placa B en 192.168.1.11. Lanzar desde el escritorio (no por ssh: sin camara).
if "%STREAMING_LASER%"=="" set STREAMING_LASER=%USERPROFILE%\Documents\GitHub\streaming-laser
cd /d "%~dp0"
"%STREAMING_LASER%\.venv\Scripts\pythonw.exe" call_main.py --sl "%STREAMING_LASER%" --peer 192.168.1.11 --board 192.168.1.11 --name Windows
