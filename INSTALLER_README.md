# RadarVisualization - Windows Installer Setup

**Complete Qt Installer Framework (IFW) Configuration for Enterprise Deployment**

## Overview

This package provides a production-ready installer setup for the RadarVisualization Qt Widgets application using Qt Installer Framework. It creates a single-run Windows installer (.exe) suitable for offline deployment in secure/defense environments.

## Prerequisites

### Required Software

1. **Qt Installer Framework (IFW) 4.5+**
   - Download: https://download.qt.io/official_releases/qt-installer-framework/
   - Install to: `C:\Qt\QtIFW-4.6.0\` (recommended)
   - Ensure `binarycreator.exe` is accessible

2. **Deployed Application**
   - Application must be deployed using `windeployqt`
   - All dependencies (Qt DLLs, platform plugins, etc.) included
   - Default location: `D:\deploy_app\`

3. **Build Tools**
   - Windows Command Prompt or PowerShell
   - MSVC Runtime (should be included in deployment)

## Directory Structure

```
RadarVisualization-Installer/
│
├── installer/                          # Main installer configuration
│   ├── config/
│   │   └── config.xml                 # Main installer configuration
│   │
│   └── packages/
│       └── com.zoppler.radar/         # Application package
│           ├── meta/
│           │   ├── package.xml        # Package metadata
│           │   ├── installscript.qs   # Installation script (shortcuts, registry)
│           │   └── license.txt        # EULA license text
│           │
│           └── data/                  # Application files (copied during build)
│               └── (deployed app files go here)
│
├── output/                            # Generated installer output (created by build script)
│   └── RadarVisualization-Setup-1.0.0.exe
│
├── build_installer.bat                # Main build script
├── test_installer.bat                 # Testing script with multiple modes
├── silent_install.qs                  # Silent installation script
├── INSTALLER_README.md                # This file
└── TROUBLESHOOTING.md                 # Common issues and solutions
```

## Quick Start Guide

### Step 1: Prepare Deployed Application

Ensure your application is deployed with all dependencies:

```batch
REM Navigate to your build directory
cd D:\RadarVisualization\build\Release

REM Deploy Qt dependencies
windeployqt --release --no-translations RadarVisualization.exe

REM Copy to deployment location
xcopy /E /I /Y * D:\deploy_app\
```

**Verify deployment:**
- Test `D:\deploy_app\RadarVisualization.exe` runs standalone
- Check for `platforms\qwindows.dll` (Qt platform plugin)
- Verify MSVC runtime DLLs present

### Step 2: Build the Installer

```batch
REM Method 1: Auto-detect IFW (if in standard location)
build_installer.bat

REM Method 2: Specify IFW path
build_installer.bat "C:\Qt\QtIFW-4.6.0\bin"
```

**Build process:**
1. Cleans previous build data
2. Copies deployed app to `installer/packages/com.zoppler.radar/data/`
3. Verifies all required files
4. Runs `binarycreator` to generate installer
5. Creates `output/RadarVisualization-Setup-1.0.0.exe`

**Expected output:**
- Installer size: ~50-150 MB (depending on Qt modules)
- Build time: 2-5 minutes
- Output: `output/RadarVisualization-Setup-1.0.0.exe`

### Step 3: Test the Installer

```batch
REM GUI test (interactive)
test_installer.bat gui

REM Silent installation test
test_installer.bat silent

REM Command-line test (custom path)
test_installer.bat cli

REM Uninstallation test
test_installer.bat uninstall
```

## Installation Features

### Standard Installation (GUI)

The installer provides:
- Welcome page with product information
- License agreement (EULA)
- Installation directory selection (default: `C:\Program Files\ZopplerRadar`)
- Installation progress
- Completion page with optional "Launch application"

### Created Shortcuts

**Desktop:**
- `Radar Visualization.lnk` → launches RadarVisualization.exe

**Start Menu (Zoppler Systems):**
- `Radar Visualization.lnk` → launches application
- `Uninstall Radar Visualization.lnk` → runs MaintenanceTool for removal

### Installation Details

- **Default Path:** `C:\Program Files\ZopplerRadar`
- **Maintenance Tool:** `MaintenanceTool.exe` (for updates/uninstall)
- **Registry:** File associations for `.radar` files (optional)
- **Start Menu:** Under "Zoppler Systems"

## Deployment Methods

### 1. Interactive GUI Installation

Standard user-friendly installation:

```batch
RadarVisualization-Setup-1.0.0.exe
```

### 2. Silent Installation

No user interaction, automatic installation:

```batch
REM Using silent script
RadarVisualization-Setup-1.0.0.exe --script silent_install.qs

REM With custom target directory
RadarVisualization-Setup-1.0.0.exe --script silent_install.qs TargetDir=C:\CustomPath
```

### 3. Command-Line Installation

Unattended with CLI parameters:

```batch
RadarVisualization-Setup-1.0.0.exe ^
    --root "C:\Program Files\ZopplerRadar" ^
    --accept-licenses ^
    --confirm-command install ^
    --verbose
```

**Parameters:**
- `--root <path>` - Installation directory
- `--accept-licenses` - Auto-accept EULA
- `--confirm-command install` - Confirm installation
- `--verbose` - Show detailed output
- `--script <file>` - Use installation script

### 4. Network Deployment (Enterprise)

For enterprise/defense deployment via Group Policy or SCCM:

```batch
REM Silent install with logging
RadarVisualization-Setup-1.0.0.exe ^
    --script silent_install.qs ^
    --verbose > install.log 2>&1

REM Check exit code
if %errorlevel% neq 0 (
    echo Installation failed - check install.log
)
```

## Uninstallation

### Method 1: Maintenance Tool (GUI)

```batch
"C:\Program Files\ZopplerRadar\MaintenanceTool.exe"
```

Or use Start Menu → "Zoppler Systems" → "Uninstall Radar Visualization"

### Method 2: Silent Uninstall

```batch
"C:\Program Files\ZopplerRadar\MaintenanceTool.exe" ^
    --uninstall ^
    --confirm-command uninstall
```

### Method 3: Windows Add/Remove Programs

Standard Windows uninstallation via Control Panel or Settings.

## Customization

### Update Version Number

Edit in **three locations**:

**1. `installer/config/config.xml`:**
```xml
<Version>1.0.0</Version>
```

**2. `installer/packages/com.zoppler.radar/meta/package.xml`:**
```xml
<Version>1.0.0</Version>
<ReleaseDate>2026-02-04</ReleaseDate>
```

**3. `build_installer.bat`:**
```batch
set INSTALLER_NAME=RadarVisualization-Setup-1.0.0.exe
```

### Change Installation Path

Edit `installer/config/config.xml`:
```xml
<TargetDir>@ApplicationsDir@/CustomFolder</TargetDir>
```

Variables:
- `@ApplicationsDir@` → `C:\Program Files`
- `@HomeDir@` → User home directory
- `@RootDir@` → System root (C:\)

### Customize Start Menu

Edit `installer/config/config.xml`:
```xml
<StartMenuDir>Your Company Name</StartMenuDir>
```

### Add Custom Icons

1. Create `.ico` files (256x256 recommended)
2. Copy to `installer/config/` directory
3. Edit `config.xml`:
```xml
<InstallerWindowIcon>installer_icon</InstallerWindowIcon>
<Logo>logo</Logo>
```
(Files: `installer_icon.ico`, `logo.png`)

### Modify License Text

Edit `installer/packages/com.zoppler.radar/meta/license.txt` with your EULA.

### Add Custom Installation Logic

Edit `installer/packages/com.zoppler.radar/meta/installscript.qs`:

```javascript
Component.prototype.createOperations = function()
{
    component.createOperations();
    
    // Add custom operations here
    // Examples:
    
    // 1. Copy additional files
    component.addOperation("Copy", 
        "@TargetDir@/source.txt", 
        "@HomeDir@/Documents/destination.txt");
    
    // 2. Execute post-install command
    component.addOperation("Execute", 
        "@TargetDir@/setup_helper.exe", 
        "--configure");
    
    // 3. Set environment variable
    component.addElevatedOperation("EnvironmentVariable",
        "RADAR_HOME",
        "@TargetDir@",
        true,  // persistent
        true); // system-wide
}
```

## Best Practices

### MSVC Runtime Handling

**Option 1: Include in deployment (Recommended for offline)**
```batch
windeployqt --release --compiler-runtime RadarVisualization.exe
```

**Option 2: Separate runtime installer**
- Package MSVC redistributable (vcredist_x64.exe)
- Run as prerequisite in `installscript.qs`:
```javascript
component.addOperation("Execute", 
    "{0,1}", // Allow failure
    "@TargetDir@/vcredist_x64.exe", 
    "/quiet", "/norestart");
```

### Platform Plugin Verification

Critical for Qt applications:
```batch
REM Verify these exist in deployed app:
D:\deploy_app\platforms\qwindows.dll
D:\deploy_app\platforms\qminimal.dll
```

Without platform plugins, application will fail with:
```
"This application failed to start because no Qt platform plugin could be initialized"
```

### Versioning Strategy

**Semantic Versioning (Major.Minor.Patch):**
- **Major:** Breaking changes, new architecture
- **Minor:** New features, backward compatible
- **Patch:** Bug fixes only

**Example progression:**
- Initial release: `1.0.0`
- Feature update: `1.1.0`
- Bug fix: `1.1.1`
- Major rewrite: `2.0.0`

### Offline Deployment Checklist

For defense/secure environments:
- ✅ All dependencies included (no internet downloads)
- ✅ MSVC runtime bundled
- ✅ No online repository URLs in `config.xml`
- ✅ Installer tested on clean Windows VM
- ✅ No Windows Update dependencies
- ✅ Works without administrator rights (test user install)

### Testing Checklist

Before deployment:
- ✅ Install on clean Windows 10 VM
- ✅ Install on clean Windows 11 VM
- ✅ Test silent installation
- ✅ Test upgrade from previous version
- ✅ Test uninstallation (verify complete removal)
- ✅ Verify shortcuts work
- ✅ Test application launch after install
- ✅ Check Start Menu entries
- ✅ Verify Add/Remove Programs entry
- ✅ Test without internet connection

## Advanced Scenarios

### Multi-Component Installation

For modular installations (optional plugins):

**Create additional packages:**
```
installer/packages/
├── com.zoppler.radar/           # Main application (required)
├── com.zoppler.radar.plugin1/   # Optional plugin
└── com.zoppler.radar.docs/      # Optional documentation
```

**In plugin's `package.xml`:**
```xml
<Dependencies>com.zoppler.radar</Dependencies>
<Default>false</Default>
<ForcedInstallation>false</ForcedInstallation>
```

### Upgrade Existing Installation

IFW handles upgrades automatically when:
1. Same package ID: `com.zoppler.radar`
2. Higher version number
3. Run new installer over existing installation

**Upgrade behavior:**
- Detects existing installation
- Shows update/modify/remove options
- Preserves user data
- Updates only changed files

### Custom Wizard Pages

Add custom UI pages for configuration:

**1. Create QML/Widget page**
**2. Add to `config.xml`:**
```xml
<ControlScript>controlscript.qs</ControlScript>
```

**3. In `controlscript.qs`:**
```javascript
function Controller() {
    installer.addWizardPage(
        component, 
        "CustomConfigPage", 
        QInstaller.ReadyForInstallation
    );
}
```

### Digital Signing (Recommended for Production)

Sign the installer for security:

```batch
REM Using signtool (Windows SDK)
signtool sign /f certificate.pfx /p password /tr http://timestamp.digicert.com /td sha256 /fd sha256 output\RadarVisualization-Setup-1.0.0.exe
```

## File Size Optimization

Reduce installer size:

### 1. Exclude Debug Symbols
```batch
REM Use release build only
windeployqt --release --no-compiler-runtime RadarVisualization.exe
```

### 2. Remove Unnecessary Qt Modules
Delete unused Qt DLLs from deployment:
- Qt6Network.dll (if no networking)
- Qt6Sql.dll (if no database)
- Qt6Multimedia.dll (if no audio/video)

### 3. Compress Translations
Remove unused translation files:
```batch
REM Keep only English
del /Q D:\deploy_app\translations\*_*.qm
```

### 4. Use Archive Compression
IFW automatically compresses data - no action needed.

## Technical Details

### Generated Installer Capabilities

- **Single-file executable:** No external dependencies
- **Embedded data:** All files compressed inside .exe
- **Self-extracting:** Extracts to temp, runs installation, cleans up
- **Maintenance tool:** Built-in for updates/removal
- **Rollback support:** Failed installations revert changes
- **Multi-language:** Supports localized installers (configurable)

### System Requirements

**Target System:**
- Windows 10/11 (64-bit)
- ~200 MB disk space (application + installer temp)
- User or Administrator privileges (configurable)

**Build System:**
- Windows 10/11
- Qt Installer Framework 4.5+
- ~500 MB disk space for build

### Qt Platform Plugin Architecture

Qt applications require platform plugins:
```
YourApp.exe
└── platforms/
    ├── qwindows.dll    # Primary Windows plugin
    └── qminimal.dll    # Minimal headless plugin
```

**Common Issues:**
- Missing `platforms` directory → Application won't start
- Wrong Qt version → DLL conflicts
- Missing MSVC runtime → DLL not found errors

## Automation Integration

### CI/CD Pipeline Integration

**Example GitHub Actions / Jenkins:**

```yaml
# Build installer step
- name: Build Installer
  run: |
    build_installer.bat "C:\Qt\QtIFW-4.6.0\bin"
  
# Upload artifact
- name: Upload Installer
  uses: actions/upload-artifact@v2
  with:
    name: RadarVisualization-Installer
    path: output/RadarVisualization-Setup-1.0.0.exe
```

### Automated Testing

```batch
REM Install silently for testing
RadarVisualization-Setup-1.0.0.exe --script silent_install.qs TargetDir=%TEMP%\TestInstall

REM Run application tests
%TEMP%\TestInstall\RadarVisualization.exe --test

REM Uninstall
%TEMP%\TestInstall\MaintenanceTool.exe --uninstall --confirm-command uninstall
```

## Support and Resources

### Qt Installer Framework Documentation
- Official Docs: https://doc.qt.io/qtinstallerframework/
- Tutorial: https://doc.qt.io/qtinstallerframework/ifw-tutorial.html
- Scripting API: https://doc.qt.io/qtinstallerframework/scripting-api.html

### Common Commands Reference

```batch
REM Build installer
binarycreator --offline-only -c config\config.xml -p packages installer.exe

REM List components (dry run)
installer.exe --list-components

REM Install to custom path
installer.exe --root "C:\Custom\Path"

REM Silent install
installer.exe --script silent.qs

REM Uninstall silent
MaintenanceTool.exe --uninstall --confirm-command uninstall

REM Create online installer (with repository)
binarycreator -c config\config.xml -p packages installer.exe

REM Create repository for updates
repogen -p packages repository

REM Update with new version
MaintenanceTool.exe --updater
```

### Package ID Naming Convention

Follow reverse domain naming:
- `com.company.product` - Main application
- `com.company.product.module` - Sub-module
- `com.company.product.docs` - Documentation

**Examples:**
- `com.zoppler.radar` ✓
- `radar.application` ✗ (too vague)
- `com.zoppler.radar.advanced_features` ✓

## License and Distribution

This installer configuration is provided for the RadarVisualization application by Zoppler Systems.

**Installer Framework License:**
- Qt Installer Framework is available under GPL and commercial licenses
- Check Qt licensing for commercial distribution
- See: https://www.qt.io/licensing/

**Your Application License:**
- Update `license.txt` with your actual EULA
- Ensure compliance with Qt license (if using LGPL/GPL Qt)

---

## Quick Reference Card

```
┌─────────────────────────────────────────────────────────────┐
│                 QUICK COMMAND REFERENCE                     │
├─────────────────────────────────────────────────────────────┤
│ BUILD                                                       │
│   build_installer.bat                                       │
│   build_installer.bat "C:\Qt\QtIFW-4.6.0\bin"              │
├─────────────────────────────────────────────────────────────┤
│ TEST                                                        │
│   test_installer.bat gui                                    │
│   test_installer.bat silent                                 │
│   test_installer.bat cli                                    │
├─────────────────────────────────────────────────────────────┤
│ INSTALL                                                     │
│   RadarVisualization-Setup-1.0.0.exe                       │
│   RadarVisualization-Setup-1.0.0.exe --script silent.qs    │
├─────────────────────────────────────────────────────────────┤
│ UNINSTALL                                                   │
│   MaintenanceTool.exe                                       │
│   MaintenanceTool.exe --uninstall --confirm-command         │
└─────────────────────────────────────────────────────────────┘
```

---

**Generated:** 2026-02-04  
**Version:** 1.0.0  
**Author:** Zoppler Systems Deployment Team  
**Contact:** support@zoppler.com
