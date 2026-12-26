@echo off
title Restore Important Windows Services
color 0A

:: Check for Administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Please right-click this file and select "Run as administrator".
    pause
    exit /b
)

echo Restoring core Microsoft Windows services to default settings...
echo.

:: --- Core System & Plug and Play ---
sc config RpcSs start= auto
sc config DcomLaunch start= auto
sc config PlugPlay start= demand
sc config Power start= auto
sc config ProfSvc start= auto
sc config EventLog start= auto
sc config Schedule start= auto

:: --- Windows Update & Installer ---
sc config wuauserv start= demand
sc config bits start= delayed-auto
sc config cryptsvc start= auto
sc config msiserver start= demand
sc config TrustedInstaller start= demand

:: --- Networking & Internet ---
sc config Dhcp start= auto
sc config Dnscache start= auto
sc config NlaSvc start= auto
sc config netprofm start= demand
sc config WlanSvc start= auto

:: --- Security & Firewall ---
sc config mpssvc start= auto
sc config BFE start= auto
sc config WinDefend start= auto
sc config wscsvc start= delayed-auto

:: --- Audio & Print ---
sc config Audiosrv start= auto
sc config AudioEndpointBuilder start= auto
sc config Spooler start= auto

echo.
echo Starting essential services...
net start wuauserv >nul 2>&1
net start bits >nul 2>&1
net start cryptsvc >nul 2>&1
net start Dhcp >nul 2>&1
net start Dnscache >nul 2>&1
net start mpssvc >nul 2>&1
net start Audiosrv >nul 2>&1
net start Spooler >nul 2>&1

echo.
echo ========================================================
echo Core services have been restored to default settings.
echo Please restart your computer for all changes to take effect.
echo ========================================================
pause
