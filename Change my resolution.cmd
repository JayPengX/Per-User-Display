@echo off
rem Changes YOUR resolution setting (only this account) to what the screen is showing right now.
set "PUD=%LOCALAPPDATA%\PerUserDisplay"
if not exist "%PUD%\PerUserDisplay.exe" (
  echo Per-user display isn't installed for %USERNAME% yet. Run Install.cmd first.
  pause
  exit /b 1
)
title Per-user display
echo   PER-USER DISPLAY     /     %USERNAME%
echo   -----------------------------------------------
echo.
echo.
echo   Previously saved
if exist "%PUD%\settings.txt" (
  findstr /b "Width Height RefreshRate" "%PUD%\settings.txt"
) else (
  echo   No saved settings yet.
)
echo.
powershell.exe -NoProfile -Command "Add-Type -AssemblyName System.Windows.Forms; $screen = [Windows.Forms.Screen]::PrimaryScreen; Write-Host ('  Main display   ' + $screen.DeviceName); Write-Host '  Check resolution and refresh rate in Windows Settings.'"
echo.
echo   S   Save the current display for this account
echo   V   View Windows display settings
echo   C   Cancel
:choose
choice /c SCV /n /m "  Choose [S/C/V]  "
if errorlevel 4 exit /b 1
if errorlevel 3 (
  start "" ms-settings:display
  goto choose
)
if errorlevel 2 exit /b 0
if not errorlevel 1 exit /b 1
start "" /wait "%PUD%\PerUserDisplay.exe" save
if errorlevel 1 (
  echo Could not save this display mode. Check the log in "%PUD%".
  pause
  exit /b 1
)
echo.
echo Saved for %USERNAME%
findstr /b "Width Height RefreshRate" "%PUD%\settings.txt"
echo.
pause
