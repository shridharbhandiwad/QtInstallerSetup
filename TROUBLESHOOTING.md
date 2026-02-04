# Troubleshooting Guide - RadarVisualization Installer

## Common Build Issues

### 1. binarycreator not found

**Error:** `'binarycreator' is not recognized as an internal or external command`

**Solution:**
- Install Qt Installer Framework from https://download.qt.io/official_releases/qt-installer-framework/
- Or specify path: `build_installer.bat "C:\Qt\QtIFW-4.6.0\bin"`

### 2. Application files not found

**Error:** `ERROR: RadarVisualization.exe not found in data directory!`

**Solution:**
- Verify deployed app exists at `D:\deploy_app\RadarVisualization.exe`
- Edit `build_installer.bat` and update `DEPLOY_SOURCE` path if different

### 3. Copy operation fails

**Error:** `ERROR: Failed to copy application files!`

**Solution:**
- Run build_installer.bat as Administrator
- Close any running instances of RadarVisualization.exe
- Check source directory is accessible

## Common Installation Issues

### 4. Qt platform plugin error

**Error:** `This application failed to start because no Qt platform plugin could be initialized`

**Solution:**
Verify platform plugins exist in deployment:
```
D:\deploy_app\platforms\qwindows.dll
D:\deploy_app\platforms\qminimal.dll
```

If missing, redeploy with windeployqt:
```batch
windeployqt --release RadarVisualization.exe
```

### 5. Missing VCRUNTIME140.dll

**Error:** `VCRUNTIME140.dll was not found`

**Solution:**
Include MSVC runtime in deployment:
```batch
windeployqt --release --compiler-runtime RadarVisualization.exe
```

### 6. Application crashes after install

**Debugging steps:**
1. Test deployed app before building installer
2. Check dependencies with Dependency Walker
3. Run from install location to see error
4. Check Windows Event Viewer for crash details

### 7. Access Denied during installation

**Cause:** Installing to Program Files without admin rights

**Solution:**
- Run installer as Administrator
- Or change default path in config.xml to user directory

### 8. Silent installation shows GUI

**Solution:**
```batch
REM Correct syntax with absolute path
RadarVisualization-Setup-1.0.0.exe --script "C:\path\to\silent_install.qs" --verbose
```

### 9. Desktop shortcut not created

**Solution:**
Run installer with verbose mode to see errors:
```batch
RadarVisualization-Setup-1.0.0.exe --verbose > install_log.txt 2>&1
```

Check log for script errors.

## Performance Issues

### 10. Build takes too long

**Optimization:**
- Use SSD for build directory
- Remove unnecessary Qt modules before building
- Exclude debug symbols: `windeployqt --release --no-debug-info`

### 11. Installer too large

**Reduction strategies:**
- Remove debug DLLs: `del *d.dll`
- Remove translations if only English needed
- Remove unused Qt modules (Qt6Network.dll, Qt6Sql.dll, etc.)

## Runtime Issues

### 12. Entry Point Not Found error

**Cause:** Qt version mismatch

**Solution:**
- Use same Qt version for build and deployment
- Clean rebuild with matching Qt installation

### 13. Works from build dir but not installed location

**Cause:** Hardcoded paths in code

**Solution:**
Use `QCoreApplication::applicationDirPath()` for all resource paths.

## Windows-Specific Issues

### 14. Windows SmartScreen blocks installer

**Cause:** Unsigned executable

**Solution:**
- Short-term: Click "More info" and "Run anyway"
- Production: Sign with code signing certificate

### 15. Antivirus flags installer

**Solution:**
- Submit to antivirus vendors for whitelisting
- Code sign the installer
- Provide SHA256 hash for verification

## Diagnostic Commands

```batch
REM Check dependencies
dumpbin /dependents RadarVisualization.exe

REM Enable Qt plugin debugging
set QT_DEBUG_PLUGINS=1
RadarVisualization.exe

REM List installer components
RadarVisualization-Setup-1.0.0.exe --list-components

REM Verbose installation
RadarVisualization-Setup-1.0.0.exe --verbose

REM Check installer logs
dir %TEMP%\*.log
```

## Debug Checklist

Before seeking help, collect:
1. Build log: `build_installer.bat > build_log.txt 2>&1`
2. Installation log with --verbose flag
3. System info: `systeminfo`
4. Qt version: `qmake --version`
5. List of deployed files
6. Error screenshots

## Resources

- Qt IFW Manual: https://doc.qt.io/qtinstallerframework/
- Qt Deployment Guide: https://doc.qt.io/qt-6/windows-deployment.html
- Dependency Walker: http://www.dependencywalker.com/

---

**Last Updated:** 2026-02-04
