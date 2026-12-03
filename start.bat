@echo off
chcp 65001 >nul
title Potapchuk launcher
set "CFG=%~dp0potapchuk_dir.txt"
set "PORT=8080"
set "DIR="
if exist "%CFG%" set /p DIR=<"%CFG%"
if defined DIR goto have
:ask
set "DIR="
set /p DIR=Paste folder with server.js, then press Enter: 
goto check
:have
echo Saved folder: %DIR%
set "NEW="
set /p NEW=Press Enter to use it, or paste a new folder: 
if defined NEW set "DIR=%NEW%"
:check
set "DIR=%DIR:"=%"
if not exist "%DIR%\server.js" (
  echo.
  echo server.js not found in "%DIR%"
  echo.
  goto ask
)
>"%CFG%" echo %DIR%
echo.
echo Starting server in "%DIR%" ...
start "Potapchuk server" /D "%DIR%" cmd /k node server.js
timeout /t 2 >nul
echo Starting tunnel. If it asks for a password just press Enter.
echo Send friends the https://....pinggy.link URL it prints.
start "Potapchuk tunnel" cmd /k ssh -p 443 -o StrictHostKeyChecking=no -o ServerAliveInterval=30 -R0:localhost:%PORT% a.pinggy.io
echo.
echo Done. Keep both new windows open while playing.
timeout /t 5 >nul
