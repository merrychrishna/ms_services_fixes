@echo off
title Restore NVIDIA Services

:: Check for Administrator privileges
net session >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Please right-click this file and select "Run as administrator".
    pause
    exit /b 1
)

echo Restoring default startup types and starting NVIDIA services...
echo.

call :RestoreService "NVDisplay.ContainerLocalSystem"
call :RestoreService "NvContainerLocalSystem"
call :RestoreService "NvTelemetryContainer"
call :RestoreService "NvBroadcast.ContainerLocalSystem"
call :RestoreService "NVFrameViewSDK"

echo.
echo Done! Restart your PC if the NVIDIA Control Panel or Overlay does not appear immediately.
pause
exit /b 0

:RestoreService
sc query "%~1" >nul 2>&1
if errorlevel 1 (
    echo [SKIP] %~1 is not installed on this system.
    goto :eof
)
echo [OK] Configuring %~1...
sc config "%~1" start= auto >nul 2>&1
net start "%~1" >nul 2>&1
goto :eof
