@echo off
title Restore NVIDIA Services
:: Check for Administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Please right-click this file and select "Run as administrator".
    pause
    exit /b 1
)

echo Restoring default startup types and starting NVIDIA services...
echo.

:: Core NVIDIA Display and Container Services
for %%S in (
    "NVDisplay.ContainerLocalSystem"
    "NvContainerLocalSystem"
    "NvTelemetryContainer"
    "NvBroadcast.ContainerLocalSystem"
    "NVFrameViewSDK"
) do (
    sc query "%%~S" >nul 2>&1
    if %errorlevel% equ 0 (
        echo Configuring %%~S...
        sc config "%%~S" start= auto >nul
        net start "%%~S" >nul 2>&1
    ) else (
        echo Skipping %%~S (not installed on this system)...
    )
)

echo.
echo Done! Restart your PC if the NVIDIA Control Panel or Overlay does not appear immediately.
pause
