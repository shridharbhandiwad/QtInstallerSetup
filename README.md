# RadarVisualization - Windows Installer Package

**Production-Ready Qt Installer Framework Configuration**

## Overview

This repository contains a complete, enterprise-ready installer setup for the **RadarVisualization** Qt Widgets application using Qt Installer Framework (IFW). It generates a single-run Windows installer suitable for offline deployment in secure environments.

## Application Information

- **Application:** RadarVisualization
- **Company:** Zoppler Systems
- **Platform:** Windows 64-bit
- **Qt Version:** Qt 6.x
- **Compiler:** MSVC 64-bit
- **Installer Type:** Single-run offline (.exe)

## Quick Start

### 1. Prerequisites

- Qt Installer Framework 4.5+ installed
- Application deployed with windeployqt to `D:\deploy_app\`
- Windows Command Prompt

### 2. Build Installer

```batch
build_installer.bat
```

Or specify IFW path:
```batch
build_installer.bat "C:\Qt\QtIFW-4.6.0\bin"
```

### 3. Test Installer

```batch
REM GUI test
test_installer.bat gui

REM Silent installation
test_installer.bat silent
```

### 4. Distribute

Installer will be created at:
```
output/RadarVisualization-Setup-1.0.0.exe
```

## Directory Structure

```
RadarVisualization-Installer/
├── installer/
│   ├── config/
│   │   └── config.xml                    # Main installer config
│   └── packages/
│       └── com.zoppler.radar/
│           ├── meta/
│           │   ├── package.xml           # Package metadata
│           │   ├── installscript.qs      # Installation script
│           │   └── license.txt           # EULA
│           └── data/                     # App files (copied during build)
├── output/                               # Generated installers
├── build_installer.bat                   # Main build script
├── test_installer.bat                    # Testing utilities
├── silent_install.qs                     # Silent install script
├── INSTALLER_README.md                   # Comprehensive documentation
├── TROUBLESHOOTING.md                    # Common issues and solutions
└── DEPLOYMENT_CHECKLIST.md               # Pre-deployment checklist
```

## Features

### Installer Capabilities

- ✅ Single-file Windows installer (.exe)
- ✅ Offline deployment (no internet required)
- ✅ Desktop shortcut creation
- ✅ Start Menu integration
- ✅ Silent/unattended installation support
- ✅ Upgrade existing installations
- ✅ Complete uninstallation
- ✅ Windows Add/Remove Programs integration
- ✅ Launch after install option

### Installation Modes

**GUI Installation:**
```batch
RadarVisualization-Setup-1.0.0.exe
```

**Silent Installation:**
```batch
RadarVisualization-Setup-1.0.0.exe --script silent_install.qs
```

**CLI Installation:**
```batch
RadarVisualization-Setup-1.0.0.exe --root "C:\CustomPath" --accept-licenses --confirm-command install
```

## Documentation

- **[INSTALLER_README.md](INSTALLER_README.md)** - Complete documentation with:
  - Detailed setup instructions
  - Customization guide
  - Best practices
  - Advanced scenarios
  - Enterprise deployment

- **[TROUBLESHOOTING.md](TROUBLESHOOTING.md)** - Solutions for:
  - Build issues
  - Installation problems
  - Runtime errors
  - Diagnostic tools

- **[DEPLOYMENT_CHECKLIST.md](DEPLOYMENT_CHECKLIST.md)** - Pre-deployment verification:
  - Build checklist
  - Testing requirements
  - Quality assurance
  - Distribution preparation

## Installation Details

- **Default Path:** `C:\Program Files\ZopplerRadar`
- **Start Menu:** Zoppler Systems
- **Desktop Shortcut:** Radar Visualization
- **Uninstaller:** MaintenanceTool.exe

## Build Scripts

### build_installer.bat
Main build script that:
1. Cleans previous builds
2. Copies deployed application to data folder
3. Verifies all required files
4. Generates single-run installer using binarycreator

### test_installer.bat
Testing utility with modes:
- `gui` - Interactive installation test
- `silent` - Silent installation test
- `cli` - Command-line installation test
- `uninstall` - Uninstallation test

### silent_install.qs
JavaScript automation for unattended installations

## Customization

### Update Version

Edit three locations:
1. `installer/config/config.xml` - `<Version>1.0.0</Version>`
2. `installer/packages/com.zoppler.radar/meta/package.xml` - `<Version>1.0.0</Version>`
3. `build_installer.bat` - `set INSTALLER_NAME=RadarVisualization-Setup-1.0.0.exe`

### Change Install Path

Edit `installer/config/config.xml`:
```xml
<TargetDir>@ApplicationsDir@/CustomFolder</TargetDir>
```

### Modify License

Edit `installer/packages/com.zoppler.radar/meta/license.txt`

## Best Practices

### Before Building
1. Test deployed application runs standalone
2. Verify platforms/qwindows.dll exists
3. Include MSVC runtime with windeployqt --compiler-runtime
4. Update version numbers in all configuration files

### Testing
1. Test on clean Windows VM without Qt
2. Test offline (no internet)
3. Verify shortcuts created
4. Test uninstallation completely removes files
5. Test upgrade from previous version

### Production
1. Sign installer with code signing certificate (recommended)
2. Generate SHA256 hash for integrity verification
3. Test on multiple Windows versions (10/11)
4. Document system requirements

## System Requirements

**Target System:**
- Windows 10/11 (64-bit)
- ~200 MB disk space
- MSVC Runtime (included with installer)

**Build System:**
- Windows 10/11
- Qt Installer Framework 4.5+
- ~500 MB disk space

## Support

For issues, consult:
1. [TROUBLESHOOTING.md](TROUBLESHOOTING.md) for common problems
2. [INSTALLER_README.md](INSTALLER_README.md) for detailed documentation
3. Qt IFW Documentation: https://doc.qt.io/qtinstallerframework/

## License

Copyright © 2026 Zoppler Systems. All Rights Reserved.

See `installer/packages/com.zoppler.radar/meta/license.txt` for application EULA.

---

**Version:** 1.0.0  
**Date:** 2026-02-04  
**Maintainer:** Zoppler Systems Deployment Team
