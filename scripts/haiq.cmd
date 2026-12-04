@echo off
PowerShell -NoProfile -ExecutionPolicy Bypass -File "%~dp0haiq.ps1" %*
exit /b %ERRORLEVEL%
