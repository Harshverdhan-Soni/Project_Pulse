@echo off
cd /d "%~dp0"
echo Closing Project Pulse if it is running...
taskkill /IM "Project Pulse.exe" /F >nul 2>&1
timeout /t 2 /nobreak >nul
echo Joining parts...
copy /b Project-Pulse.zip.001+Project-Pulse.zip.002+Project-Pulse.zip.003+Project-Pulse.zip.004+Project-Pulse.zip.005 Project-Pulse.zip >nul
if errorlevel 1 ( echo One of the 5 parts is missing. Put all parts in this folder. & pause & exit /b 1 )
echo Installing to %LOCALAPPDATA%\ProjectPulse ...
powershell -NoProfile -Command "try { if (Test-Path \"$env:LOCALAPPDATA\ProjectPulse\Project Pulse\") { Remove-Item -Recurse -Force \"$env:LOCALAPPDATA\ProjectPulse\Project Pulse\" -ErrorAction Stop }; Expand-Archive -Force 'Project-Pulse.zip' \"$env:LOCALAPPDATA\ProjectPulse\" -ErrorAction Stop } catch { Write-Host ('Install failed: ' + $_.Exception.Message); exit 1 }"
if errorlevel 1 ( echo. & echo Project Pulse may still be open. Close it, or restart Windows, then run this again. & pause & exit /b 1 )
powershell -NoProfile -Command "$d=\"$env:LOCALAPPDATA\ProjectPulse\Project Pulse\"; $s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\Project Pulse.lnk'); $s.TargetPath=\"$d\Project Pulse.exe\"; $s.WorkingDirectory=$d; $s.IconLocation=\"$d\resources\icon.ico,0\"; $s.Save()"
del Project-Pulse.zip >nul 2>&1
echo Done. A "Project Pulse" shortcut is on your desktop. Your data stays in %APPDATA%\Project Pulse.
start "" "%LOCALAPPDATA%\ProjectPulse\Project Pulse\Project Pulse.exe"
timeout /t 3 >nul
