# Quick Reference - RadarVisualization Installer

## Essential Commands

### Build Installer
```batch
build_installer.bat
build_installer.bat "C:\Qt\QtIFW-4.6.0\bin"
```

### Test Installer
```batch
test_installer.bat gui      # Interactive test
test_installer.bat silent   # Silent installation test
test_installer.bat cli      # CLI installation test
test_installer.bat uninstall # Uninstallation test
```

### Install (User)
```batch
# GUI installation
RadarVisualization-Setup-1.0.0.exe

# Silent installation
RadarVisualization-Setup-1.0.0.exe --script silent_install.qs

# Custom path
RadarVisualization-Setup-1.0.0.exe --root "C:\CustomPath" --accept-licenses --confirm-command install

# With logging
RadarVisualization-Setup-1.0.0.exe --verbose > install.log 2>&1
```

### Uninstall
```batch
# GUI uninstall
"C:\Program Files\ZopplerRadar\MaintenanceTool.exe"

# Silent uninstall
"C:\Program Files\ZopplerRadar\MaintenanceTool.exe" --uninstall --confirm-command uninstall
```

## Directory Structure Quick Map

```
installer/config/config.xml           → Main installer configuration
installer/packages/com.zoppler.radar/meta/package.xml → Package info
installer/packages/com.zoppler.radar/meta/installscript.qs → Installation logic
installer/packages/com.zoppler.radar/meta/license.txt → EULA
installer/packages/com.zoppler.radar/data/ → App files (auto-populated)
output/ → Generated installer
```

## Version Update Quick Steps

1. Update `installer/config/config.xml`:
   ```xml
   <Version>1.1.0</Version>
   ```

2. Update `installer/packages/com.zoppler.radar/meta/package.xml`:
   ```xml
   <Version>1.1.0</Version>
   <ReleaseDate>2026-02-10</ReleaseDate>
   ```

3. Update `build_installer.bat`:
   ```batch
   set INSTALLER_NAME=RadarVisualization-Setup-1.1.0.exe
   ```

4. Rebuild installer

## Deployment Paths

- **Application Source:** `D:\deploy_app\`
- **Installer Config:** `installer/`
- **Generated Installer:** `output/RadarVisualization-Setup-1.0.0.exe`
- **Default Install Path:** `C:\Program Files\ZopplerRadar`
- **Desktop Shortcut:** `%USERPROFILE%\Desktop\Radar Visualization.lnk`
- **Start Menu:** `%APPDATA%\Microsoft\Windows\Start Menu\Programs\Zoppler Systems\`

## Common Issues Quick Fix

| Issue | Quick Fix |
|-------|-----------|
| binarycreator not found | Install Qt IFW or specify path |
| App files not found | Update `DEPLOY_SOURCE` in build_installer.bat |
| Platform plugin error | Verify `platforms\qwindows.dll` exists in deployed app |
| VCRUNTIME missing | Use `windeployqt --compiler-runtime` |
| Access denied | Run as Administrator or change install path |
| Silent install shows GUI | Use full path to silent_install.qs |

## Diagnostic Commands

```batch
# Check dependencies
dumpbin /dependents RadarVisualization.exe

# Enable Qt debug
set QT_DEBUG_PLUGINS=1
RadarVisualization.exe

# List components
RadarVisualization-Setup-1.0.0.exe --list-components

# Generate SHA256 hash
certutil -hashfile output\RadarVisualization-Setup-1.0.0.exe SHA256
```

## File Checklist

**Before building:**
- [ ] App deployed with windeployqt
- [ ] platforms\qwindows.dll exists
- [ ] Version numbers updated (3 files)
- [ ] License.txt updated

**After building:**
- [ ] Installer in output/ directory
- [ ] Size 50-150 MB typical
- [ ] Test on clean Windows VM
- [ ] Verify shortcuts work

## IFW Variables

| Variable | Resolves To |
|----------|-------------|
| `@ApplicationsDir@` | `C:\Program Files` |
| `@HomeDir@` | User home directory |
| `@RootDir@` | `C:\` |
| `@TargetDir@` | Chosen installation directory |
| `@DesktopDir@` | User desktop |
| `@StartMenuDir@` | Start menu location |

## Package ID Convention

Format: `com.company.product`
- Main app: `com.zoppler.radar`
- Sub-module: `com.zoppler.radar.module`
- Plugin: `com.zoppler.radar.plugin`

## Build Flags

```batch
# Offline installer (default)
binarycreator --offline-only -c config.xml -p packages output.exe

# Online installer (with repository)
binarycreator -c config.xml -p packages output.exe

# Verbose output
binarycreator -v ...

# Create repository for updates
repogen -p packages repository/
```

## Testing Scenarios

1. **Basic:** GUI install → launch app → uninstall
2. **Silent:** Silent install → verify shortcuts → silent uninstall
3. **Custom path:** CLI install to custom location
4. **Upgrade:** Install v1.0 → install v1.1 → verify upgrade
5. **Offline:** Test without network connection
6. **Clean VM:** Test on Windows without Qt/dev tools

## Enterprise Deployment

```batch
# Group Policy deployment
\\server\share\RadarVisualization-Setup-1.0.0.exe --script silent_install.qs

# With logging for monitoring
for /f %%i in (computers.txt) do ^
  psexec \\%%i \\server\share\RadarVisualization-Setup-1.0.0.exe ^
    --script silent_install.qs --verbose > %%i-install.log
```

## Documentation Index

- **[README.md](README.md)** - Overview and quick start
- **[INSTALLER_README.md](INSTALLER_README.md)** - Complete documentation
- **[TROUBLESHOOTING.md](TROUBLESHOOTING.md)** - Problem solving
- **[DEPLOYMENT_CHECKLIST.md](DEPLOYMENT_CHECKLIST.md)** - QA checklist
- **[QUICK_REFERENCE.md](QUICK_REFERENCE.md)** - This file

---

**Print this page for quick reference during deployment!**
