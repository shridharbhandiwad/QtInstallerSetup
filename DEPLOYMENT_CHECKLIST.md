# RadarVisualization Deployment Checklist

## Pre-Build Checklist

### Application Preparation
- [ ] Application builds successfully in Release mode
- [ ] All features tested and working
- [ ] Version number updated in code
- [ ] Application icon set

### Deployment Preparation
- [ ] Run windeployqt on release executable
```batch
cd D:\RadarVisualization\build\Release
windeployqt --release --compiler-runtime RadarVisualization.exe
```
- [ ] Copy deployed files to `D:\deploy_app\`
- [ ] Test executable from `D:\deploy_app\` directory
- [ ] Verify platforms\qwindows.dll exists
- [ ] Verify all required DLLs present

### Version Updates
- [ ] Update version in `installer/config/config.xml`
- [ ] Update version in `installer/packages/com.zoppler.radar/meta/package.xml`
- [ ] Update release date in package.xml
- [ ] Update installer filename in `build_installer.bat`
- [ ] Update license.txt if needed

## Build Checklist

### Building Installer
- [ ] Qt Installer Framework installed
- [ ] Run `build_installer.bat`
- [ ] Build completes without errors
- [ ] Installer created in `output/` directory
- [ ] Installer size reasonable (50-150 MB typical)

### Quality Checks
- [ ] Installer filename follows naming convention
- [ ] File size documented
- [ ] SHA256 hash generated
```batch
certutil -hashfile output\RadarVisualization-Setup-1.0.0.exe SHA256
```

## Testing Checklist

### Clean Environment Testing
- [ ] Test on clean Windows 10 VM (no Qt installed)
- [ ] Test on clean Windows 11 VM (no Qt installed)
- [ ] Test without internet connection (offline verification)

### Installation Testing
- [ ] GUI installation completes successfully
- [ ] Silent installation works: `installer.exe --script silent_install.qs`
- [ ] CLI installation works with custom path
- [ ] Installation to default path (Program Files)
- [ ] Installation to custom user path

### Post-Installation Verification
- [ ] Application launches successfully
- [ ] Desktop shortcut created and works
- [ ] Start Menu shortcut created and works
- [ ] Uninstall shortcut in Start Menu exists
- [ ] Application icon displays correctly
- [ ] All features functional after installation

### Shortcut Verification
- [ ] Desktop: "Radar Visualization" shortcut
- [ ] Start Menu: "Zoppler Systems" folder exists
- [ ] Start Menu: "Radar Visualization" launches app
- [ ] Start Menu: "Uninstall Radar Visualization" works

### Registry and System Integration
- [ ] Application appears in Add/Remove Programs
- [ ] Correct publisher name displayed
- [ ] Correct version number shown
- [ ] Estimated size accurate

### Upgrade Testing (if applicable)
- [ ] Install previous version first
- [ ] Run new installer over old installation
- [ ] Upgrade detected and offered
- [ ] Upgrade completes successfully
- [ ] User data/settings preserved
- [ ] New version launches correctly

### Uninstallation Testing
- [ ] MaintenanceTool.exe present in install directory
- [ ] GUI uninstall via MaintenanceTool works
- [ ] Silent uninstall works
- [ ] Desktop shortcut removed
- [ ] Start Menu entries removed
- [ ] Application directory removed (or only user data remains)
- [ ] Registry entries cleaned

### Administrative Testing
- [ ] Install with administrator rights
- [ ] Install with standard user rights (to user directory)
- [ ] Multi-user installation (all users access)

### Edge Cases
- [ ] Install to path with spaces
- [ ] Install to long path name
- [ ] Install with non-ASCII characters in path
- [ ] Installation when old version running (should prompt)
- [ ] Disk space insufficient (should warn)
- [ ] Installation interrupted (rollback works)

## Pre-Distribution Checklist

### Documentation
- [ ] INSTALLER_README.md reviewed and accurate
- [ ] TROUBLESHOOTING.md updated with known issues
- [ ] Version history documented
- [ ] Installation instructions clear

### Security (Production)
- [ ] Installer signed with code signing certificate (if available)
- [ ] SHA256 hash published
- [ ] Virus scan clean (VirusTotal.com)
- [ ] SmartScreen reputation checked

### Distribution Package
- [ ] Installer filename descriptive and versioned
- [ ] README.txt for distribution included
- [ ] License.txt included (if distributing separately)
- [ ] Release notes prepared
- [ ] System requirements documented

### Final Verification
- [ ] Installer tested on representative target systems
- [ ] Installation time acceptable (<5 minutes)
- [ ] No errors in Windows Event Viewer after install
- [ ] Application performance acceptable
- [ ] All documented features working

## Distribution Methods

### Direct Distribution
- [ ] Upload to company server/portal
- [ ] File integrity check available
- [ ] Download instructions provided

### Enterprise Deployment
- [ ] Silent install script tested
- [ ] Group Policy deployment tested (if applicable)
- [ ] SCCM package created (if applicable)
- [ ] Deployment documentation for IT department

### Offline Media (if applicable)
- [ ] Burn to DVD/USB
- [ ] Autorun.inf configured
- [ ] README on media root
- [ ] Multiple copies tested

## Post-Distribution

### Monitoring
- [ ] Track installation success rate
- [ ] Monitor support tickets for issues
- [ ] Collect user feedback
- [ ] Track uninstall rate

### Documentation
- [ ] Document known issues encountered
- [ ] Update troubleshooting guide
- [ ] Prepare FAQ based on user questions

### Version Control
- [ ] Installer source committed to repository
- [ ] Tag release in version control
- [ ] Archive final installer binary
- [ ] Document build environment details

---

## Quick Test Script

```batch
@echo off
echo Running Quick Installer Tests...
echo.

echo [1/5] Building installer...
call build_installer.bat "C:\Qt\QtIFW-4.6.0\bin"
if %errorlevel% neq 0 goto ERROR

echo [2/5] Testing GUI installation...
start /wait output\RadarVisualization-Setup-1.0.0.exe
echo     Press any key after testing installation...
pause

echo [3/5] Testing application launch...
start "" "C:\Program Files\ZopplerRadar\RadarVisualization.exe"
echo     Press any key after testing application...
pause

echo [4/5] Testing uninstallation...
start /wait "C:\Program Files\ZopplerRadar\MaintenanceTool.exe"
echo     Press any key after testing uninstallation...
pause

echo [5/5] All tests completed!
goto END

:ERROR
echo ERROR: Build or test failed!
pause
exit /b 1

:END
echo.
echo ========================================
echo Test cycle completed successfully!
echo ========================================
pause
```

---

**Version:** 1.0.0  
**Last Updated:** 2026-02-04  
**Owner:** Zoppler Systems Deployment Team
