@echo off
REM ========================================================================
REM Radar Visualization - Installer Testing Script
REM Zoppler Systems - Enterprise Deployment
REM ========================================================================
REM
REM This script provides various testing scenarios for the installer
REM
REM Usage:
REM   test_installer.bat [mode]
REM
REM Modes:
REM   gui       - Test with GUI (default)
REM   silent    - Test silent installation
REM   cli       - Test command-line installation
REM   uninstall - Test uninstallation
REM ========================================================================

setlocal enabledelayedexpansion

set INSTALLER_PATH=%~dp0output\RadarVisualization-Setup-1.0.0.exe
set TEST_MODE=%1

if "%TEST_MODE%"=="" set TEST_MODE=gui

echo.
echo ========================================================================
echo Radar Visualization Installer Testing
echo ========================================================================
echo.

REM Check if installer exists
if not exist "%INSTALLER_PATH%" (
    echo ERROR: Installer not found at: %INSTALLER_PATH%
    echo.
    echo Please build the installer first using build_installer.bat
    pause
    exit /b 1
)

echo Installer: %INSTALLER_PATH%
echo Test Mode: %TEST_MODE%
echo.

if /i "%TEST_MODE%"=="gui" goto TEST_GUI
if /i "%TEST_MODE%"=="silent" goto TEST_SILENT
if /i "%TEST_MODE%"=="cli" goto TEST_CLI
if /i "%TEST_MODE%"=="uninstall" goto TEST_UNINSTALL

echo ERROR: Unknown test mode: %TEST_MODE%
echo.
echo Valid modes: gui, silent, cli, uninstall
pause
exit /b 1

:TEST_GUI
echo Starting GUI installation test...
echo.
echo Instructions:
echo - Follow the installation wizard
echo - Verify all pages display correctly
echo - Check license agreement
echo - Verify desktop and start menu shortcuts after installation
echo.
pause
"%INSTALLER_PATH%"
goto END

:TEST_SILENT
echo Starting silent installation test...
echo.
echo This will install without user interaction.
echo Installation log will be created in current directory.
echo.
pause

set SILENT_SCRIPT=%~dp0silent_install.qs
if not exist "%SILENT_SCRIPT%" (
    echo ERROR: Silent install script not found: %SILENT_SCRIPT%
    pause
    exit /b 1
)

echo Running silent installation...
"%INSTALLER_PATH%" --script "%SILENT_SCRIPT%" --verbose
echo.
echo Silent installation completed.
echo.
echo Verify:
echo - Check if application is installed at: C:\Program Files\ZopplerRadar
echo - Check desktop shortcut
echo - Check start menu entry under "Zoppler Systems"
echo.
pause
goto END

:TEST_CLI
echo Starting command-line installation test...
echo.
echo This will use command-line parameters for unattended installation.
echo.
set CLI_TARGET=C:\TestInstall\ZopplerRadar

echo Installation target: %CLI_TARGET%
echo.
pause

echo Running CLI installation...
"%INSTALLER_PATH%" ^
    --root "%CLI_TARGET%" ^
    --accept-licenses ^
    --confirm-command install ^
    --verbose

echo.
echo CLI installation completed.
echo.
echo Verify installation at: %CLI_TARGET%
echo.
pause
goto END

:TEST_UNINSTALL
echo Uninstallation Test
echo.
echo Checking for installed application...
echo.

set MAINTENANCE_TOOL=C:\Program Files\ZopplerRadar\MaintenanceTool.exe

if not exist "%MAINTENANCE_TOOL%" (
    echo Application not found at default location.
    echo Please provide the path to MaintenanceTool.exe:
    set /p MAINTENANCE_TOOL="Path: "
)

if not exist "%MAINTENANCE_TOOL%" (
    echo ERROR: MaintenanceTool not found!
    echo Please install the application first.
    pause
    exit /b 1
)

echo Found maintenance tool: %MAINTENANCE_TOOL%
echo.
echo Starting uninstaller...
pause

"%MAINTENANCE_TOOL%"

echo.
echo Uninstallation completed.
echo.
echo Verify:
echo - Application directory removed
echo - Desktop shortcut removed
echo - Start menu entries removed
echo.
pause
goto END

:END
echo.
echo ========================================================================
echo Test completed
echo ========================================================================
echo.
endlocal
