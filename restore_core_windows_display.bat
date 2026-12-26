@echo off
title Restore Core Windows Display & System Services

:: Check for Administrator privileges
net session >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Please right-click this file and select "Run as administrator".
    pause
    exit /b 1
)

echo Restoring critical Windows services for display, GPU, and desktop shell...
echo.

:: Automatic services required for GPU detection, PnP, and desktop rendering
call :SetAuto "PlugPlay"
call :SetAuto "DeviceInstall"
call :SetAuto "DcomLaunch"
call :SetAuto "RpcSs"
call :SetAuto "Power"
call :SetAuto "SystemEventsBroker"
call :SetAuto "Themes"
call :SetAuto "SENS"
call :SetAuto "UxSms"
call :SetAuto "DispBrokerDesktopSvc"
call :SetAuto "NVDisplay.ContainerLocalSystem"
call :SetAuto "NvContainerLocalSystem"

:: Manual (Trigger-Start) services needed on demand
call :SetDemand "DsmSvc"
call :SetDemand "ProfSvc"
call :SetDemand "hidserv"

echo.
echo [DONE] Core services restored. You MUST restart your PC now for the GPU driver and resolution to reload.
pause
exit /b 0

:SetAuto
sc query "%~1" >nul 2>&1
if errorlevel 1 (
    echo [SKIP] %~1 not found.
    goto :eof
)
echo [AUTO] Restoring %~1...
sc config "%~1" start= auto >nul 2>&1
net start "%~1" >nul 2>&1
goto :eof

:SetDemand
sc query "%~1" >nul 2>&1
if errorlevel 1 (
    echo [SKIP] %~1 not found.
    goto :eof
)
echo [MANUAL] Restoring %~1...
sc config "%~1" start= demand >nul 2>&1
net start "%~1" >nul 2>&1
goto :eof
