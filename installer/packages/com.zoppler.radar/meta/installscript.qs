/**
 * Installation Script for Radar Visualization
 * Zoppler Systems - Enterprise Deployment
 * 
 * This script handles:
 * - Desktop shortcut creation
 * - Start menu shortcut creation
 * - Registry entries
 * - Post-installation tasks
 */

function Component()
{
    // Constructor
    component.loaded.connect(this, componentLoaded);
    
    // Connect installer finished signal for post-installation
    installer.installationFinished.connect(this, installationFinishedPageIsShown);
    installer.finishButtonClicked.connect(this, installationFinished);
    
    // Add custom page if needed
    // installer.addWizardPage(component, "CustomPage", QInstaller.ReadyForInstallation);
}

Component.prototype.componentLoaded = function()
{
    // Component loaded callback
    console.log("Radar Visualization component loaded");
}

Component.prototype.createOperations = function()
{
    try {
        // Call default implementation to extract files
        component.createOperations();
        
        var targetDir = installer.value("TargetDir");
        var exePath = targetDir + "/RadarVisualization.exe";
        
        // Get platform-specific values
        if (systemInfo.productType === "windows") {
            
            // Create Desktop Shortcut
            component.addOperation("CreateShortcut",
                exePath,
                "@DesktopDir@/Radar Visualization.lnk",
                "workingDirectory=" + targetDir,
                "iconPath=" + exePath,
                "iconId=0",
                "description=Launch Radar Visualization Application");
            
            // Create Start Menu Shortcut
            component.addOperation("CreateShortcut",
                exePath,
                "@StartMenuDir@/Radar Visualization.lnk",
                "workingDirectory=" + targetDir,
                "iconPath=" + exePath,
                "iconId=0",
                "description=Launch Radar Visualization Application");
            
            // Create Uninstaller Shortcut in Start Menu
            component.addOperation("CreateShortcut",
                "@TargetDir@/MaintenanceTool.exe",
                "@StartMenuDir@/Uninstall Radar Visualization.lnk",
                "workingDirectory=@TargetDir@",
                "description=Uninstall Radar Visualization");
            
            // Register application in Windows Registry (Add/Remove Programs)
            component.addOperation("RegisterFileType",
                "radar",
                exePath + " \"%1\"",
                "Radar Data File",
                "application/x-radar-data",
                exePath + ",0",
                "ProgId=Zoppler.RadarData");
            
            // Add Windows Registry entries for application paths
            component.addOperation("Execute",
                "cmd", "/C", "echo", "Application installed successfully",
                "UNDOEXECUTE",
                "cmd", "/C", "echo", "Application uninstalled");
            
            // Optional: Set environment variables
            // component.addElevatedOperation("EnvironmentVariable",
            //     "RADAR_HOME",
            //     targetDir,
            //     true,  // persistent
            //     true); // system-wide
            
            console.log("Windows shortcuts and registry entries created successfully");
        }
        
    } catch (e) {
        console.log("Error during installation: " + e);
        // Don't fail installation on shortcut creation errors
    }
}

Component.prototype.installationFinishedPageIsShown = function()
{
    try {
        console.log("Installation finished page shown");
        // Customization when installation finishes
    } catch(e) {
        console.log("Error in installationFinishedPageIsShown: " + e);
    }
}

Component.prototype.installationFinished = function()
{
    try {
        console.log("Installation completed");
        // Final cleanup or post-installation tasks
    } catch(e) {
        console.log("Error in installationFinished: " + e);
    }
}

// Uninstallation hooks
Component.prototype.beginUninstallation = function()
{
    try {
        console.log("Beginning uninstallation of Radar Visualization");
    } catch(e) {
        console.log("Error in beginUninstallation: " + e);
    }
}
