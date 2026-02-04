@echo off
REM ========================================================================
REM Radar Visualization - Windows Installer Build Script
REM Zoppler Systems - Enterprise Deployment
REM ========================================================================
REM
REM Prerequisites:
REM 1. Qt Installer Framework (IFW) installed
REM 2. binarycreator.exe in PATH or Qt IFW bin directory
REM 3. Deployed application in D:\deploy_app\
REM
REM Usage:
REM   build_installer.bat [IFW_PATH]
REM
REM Example:
REM   build_installer.bat "C:\Qt\QtIFW-4.6.0\bin"
REM ========================================================================

setlocal enabledelayedexpansion

echo.
echo ========================================================================
echo Radar Visualization Installer Builder
echo Zoppler Systems - Enterprise Edition
echo ========================================================================
echo.

REM Configuration
set INSTALLER_NAME=RadarVisualization-Setup-1.0.0.exe
set INSTALLER_DIR=%~dp0installer
set OUTPUT_DIR=%~dp0output
set DATA_DIR=%INSTALLER_DIR%\packages\com.zoppler.radar\data
set DEPLOY_SOURCE=D:\deploy_app

REM Check if IFW path is provided as argument
if not "%~1"=="" (
    set IFW_BIN=%~1
    echo Using provided IFW path: !IFW_BIN!
) else (
    REM Try common IFW installation paths
    if exist "C:\Qt\QtIFW-4.6.0\bin\binarycreator.exe" (
        set IFW_BIN=C:\Qt\QtIFW-4.6.0\bin
    ) else if exist "C:\Qt\QtIFW-4.5.0\bin\binarycreator.exe" (
        set IFW_BIN=C:\Qt\QtIFW-4.5.0\bin
    ) else if exist "C:\Qt\Tools\QtInstallerFramework\4.6\bin\binarycreator.exe" (
        set IFW_BIN=C:\Qt\Tools\QtInstallerFramework\4.6\bin
    ) else (
        REM Check if binarycreator is in PATH
        where binarycreator.exe >nul 2>&1
        if !errorlevel! equ 0 (
            set IFW_BIN=
            echo Found binarycreator in PATH
        ) else (
            echo ERROR: Qt Installer Framework not found!
            echo.
            echo Please install Qt IFW or provide the path as argument:
            echo   build_installer.bat "C:\Qt\QtIFW-4.6.0\bin"
            echo.
            echo Download from: https://download.qt.io/official_releases/qt-installer-framework/
            pause
            exit /b 1
        )
    )
)

REM Verify binarycreator exists
if not "%IFW_BIN%"=="" (
    if not exist "%IFW_BIN%\binarycreator.exe" (
        echo ERROR: binarycreator.exe not found at: %IFW_BIN%
        pause
        exit /b 1
    )
    set BINARYCREATOR=%IFW_BIN%\binarycreator.exe
) else (
    set BINARYCREATOR=binarycreator.exe
)

echo Found binarycreator: !BINARYCREATOR!
echo.

REM Step 1: Clean previous data
echo [Step 1/4] Cleaning previous build data...
if exist "%DATA_DIR%" (
    rmdir /s /q "%DATA_DIR%"
)
mkdir "%DATA_DIR%"

if exist "%OUTPUT_DIR%" (
    rmdir /s /q "%OUTPUT_DIR%"
)
mkdir "%OUTPUT_DIR%"

echo   Done.
echo.

REM Step 2: Copy deployed application to data directory
echo [Step 2/4] Copying deployed application...
if not exist "%DEPLOY_SOURCE%" (
    echo ERROR: Deployed application not found at: %DEPLOY_SOURCE%
    echo.
    echo Please ensure windeployqt has been run and files are at:
    echo   %DEPLOY_SOURCE%
    echo.
    echo Or update DEPLOY_SOURCE in this script to point to your deployed app.
    pause
    exit /b 1
)

echo   Copying from: %DEPLOY_SOURCE%
echo   Copying to:   %DATA_DIR%
xcopy /E /I /Y /Q "%DEPLOY_SOURCE%\*" "%DATA_DIR%\" >nul
if !errorlevel! neq 0 (
    echo ERROR: Failed to copy application files!
    pause
    exit /b 1
)
echo   Done. Files copied successfully.
echo.

REM Step 3: Verify critical files
echo [Step 3/4] Verifying installation package...
if not exist "%DATA_DIR%\RadarVisualization.exe" (
    echo ERROR: RadarVisualization.exe not found in data directory!
    echo   Expected at: %DATA_DIR%\RadarVisualization.exe
    pause
    exit /b 1
)

if not exist "%INSTALLER_DIR%\config\config.xml" (
    echo ERROR: config.xml not found!
    pause
    exit /b 1
)

if not exist "%INSTALLER_DIR%\packages\com.zoppler.radar\meta\package.xml" (
    echo ERROR: package.xml not found!
    pause
    exit /b 1
)

echo   All required files verified.
echo.

REM Step 4: Build the installer
echo [Step 4/4] Building installer package...
echo   Creating single-run offline installer...
echo   This may take several minutes...
echo.

"%BINARYCREATOR%" --offline-only -c "%INSTALLER_DIR%\config\config.xml" -p "%INSTALLER_DIR%\packages" "%OUTPUT_DIR%\%INSTALLER_NAME%" -v

if !errorlevel! neq 0 (
    echo.
    echo ERROR: Installer build failed!
    echo Check the error messages above for details.
    pause
    exit /b 1
)

echo.
echo ========================================================================
echo SUCCESS! Installer built successfully!
echo ========================================================================
echo.
echo Installer location: %OUTPUT_DIR%\%INSTALLER_NAME%
echo.

REM Get file size
for %%A in ("%OUTPUT_DIR%\%INSTALLER_NAME%") do (
    set SIZE=%%~zA
    set /a SIZE_MB=!SIZE! / 1048576
)
echo Installer size: !SIZE_MB! MB
echo.

echo To test the installer:
echo   %OUTPUT_DIR%\%INSTALLER_NAME%
echo.
echo For silent installation:
echo   %OUTPUT_DIR%\%INSTALLER_NAME% --script silent_install.qs
echo.
echo For command-line installation:
echo   %OUTPUT_DIR%\%INSTALLER_NAME% --root "C:\InstallPath" --accept-licenses --confirm-command install
echo.
echo ========================================================================

REM Open output directory
explorer "%OUTPUT_DIR%"

pause
endlocal
