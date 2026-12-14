@echo off
cd /d "%~dp0"
set "APPDIR=%LOCALAPPDATA%\ProjectPulse\Project Pulse"
if not exist "%APPDIR%\Project Pulse.exe" (
  echo Project Pulse is not installed in %APPDIR%.
  echo Install v1.4.0 first ^(Join-and-Extract.bat in the "Project Pulse v1.4.0" folder^), then run this again.
  pause
  exit /b 1
)
if not exist "app.asar" ( echo app.asar is missing from this folder. & pause & exit /b 1 )
echo Closing Project Pulse if it is running...
taskkill /IM "Project Pulse.exe" /F >nul 2>&1
timeout /t 2 /nobreak >nul
echo Updating Project Pulse to v1.5.9 ...
copy /y "%APPDIR%\resources\app.asar" "%APPDIR%\resources\app.asar.previous.bak" >nul
copy /y "app.asar" "%APPDIR%\resources\app.asar" >nul
if errorlevel 1 ( echo. & echo Could not replace the app file - Project Pulse may still be open. Close it and run this again. & pause & exit /b 1 )
echo Done. Your data in %APPDATA%\Project Pulse is unchanged.
start "" "%APPDIR%\Project Pulse.exe"
timeout /t 3 >nul
