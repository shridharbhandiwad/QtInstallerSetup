/**
 * Silent Installation Script for Radar Visualization
 * Zoppler Systems - Enterprise Deployment
 * 
 * Usage:
 *   RadarVisualization-Setup-1.0.0.exe --script silent_install.qs
 * 
 * Custom Installation Path:
 *   RadarVisualization-Setup-1.0.0.exe --script silent_install.qs 
 *       TargetDir=C:\CustomPath\ZopplerRadar
 */

function Controller() {
    installer.setMessageBoxAutomaticAnswer("OverwriteTargetDirectory", QMessageBox.Yes);
    installer.setMessageBoxAutomaticAnswer("stopProcessesForUpdates", QMessageBox.Ignore);
    installer.autoRejectMessageBoxes();
    
    // Connect to page signals
    installer.installationFinished.connect(function() {
        gui.clickButton(buttons.NextButton);
    });
}

// Introduction Page
Controller.prototype.IntroductionPageCallback = function() {
    console.log("Introduction page - auto advancing");
    gui.clickButton(buttons.NextButton, 1000);
}

// Target Directory Page
Controller.prototype.TargetDirectoryPageCallback = function() {
    var page = gui.currentPageWidget();
    
    // Check if custom target directory is specified
    if (installer.value("TargetDir") === "") {
        // Use default from config.xml
        console.log("Using default installation directory");
    } else {
        console.log("Installing to: " + installer.value("TargetDir"));
    }
    
    gui.clickButton(buttons.NextButton, 500);
}

// Component Selection Page (usually skipped for single component)
Controller.prototype.ComponentSelectionPageCallback = function() {
    console.log("Component selection - auto advancing");
    gui.clickButton(buttons.NextButton, 500);
}

// License Agreement Page
Controller.prototype.LicenseAgreementPageCallback = function() {
    console.log("Accepting license agreement");
    var page = gui.currentPageWidget();
    
    if (page != null) {
        // Accept license
        page.AcceptLicenseRadioButton.setChecked(true);
    }
    
    gui.clickButton(buttons.NextButton, 500);
}

// Start Menu Directory Page
Controller.prototype.StartMenuDirectoryPageCallback = function() {
    console.log("Start menu configuration - auto advancing");
    gui.clickButton(buttons.NextButton, 500);
}

// Ready for Installation Page
Controller.prototype.ReadyForInstallationPageCallback = function() {
    console.log("Ready for installation - starting installation");
    gui.clickButton(buttons.NextButton, 500);
}

// Perform Installation Page (automatic)
Controller.prototype.PerformInstallationPageCallback = function() {
    console.log("Installation in progress...");
}

// Installation Finished Page
Controller.prototype.FinishedPageCallback = function() {
    var page = gui.currentPageWidget();
    
    if (page != null) {
        // Uncheck "Launch application" for silent install
        if (page.RunItCheckBox) {
            page.RunItCheckBox.setChecked(false);
        }
    }
    
    console.log("Installation finished successfully");
    gui.clickButton(buttons.FinishButton, 500);
}
