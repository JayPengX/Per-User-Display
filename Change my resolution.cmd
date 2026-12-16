@echo off
rem Changes YOUR resolution setting (only this account) to what the screen is showing right now.
set "PUD=%LOCALAPPDATA%\PerUserDisplay"
if not exist "%PUD%\PerUserDisplay.exe" (
  echo Per-user display isn't installed for %USERNAME% yet. Run Install.cmd first.
  pause
  exit /b 1
)
title Per-user display
echo Save the current main display for %USERNAME%
echo.
echo Previously saved for this account
findstr /b "Width Height RefreshRate" "%PUD%\settings.txt"
echo.
powershell.exe -NoProfile -Command "Add-Type -AssemblyName System.Windows.Forms; $screen = [Windows.Forms.Screen]::PrimaryScreen; Write-Host ('Main display   ' + $screen.DeviceName); Write-Host 'Review the resolution and refresh rate in Windows Settings before saving.'"
echo.
choice /c SC /n /m "[S] Save current settings    [C] Cancel  "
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
