# Allow running scripts temporarily
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force

# Install NuGet provider
Install-PackageProvider -Name NuGet -MinimumVersion 2.8.5.201 -Force

# Install Graph module for Autopilot
Install-Module Microsoft.Graph.DeviceManagement.Enrollment -Scope CurrentUser -Force

# Import the module
Import-Module Microsoft.Graph.DeviceManagement.Enrollment

# Connect to Microsoft Graph with required permissions
Connect-MgGraph -Scopes "DeviceManagementServiceConfig.ReadWrite.All"

# Get Autopilot profiles
Get-MgDeviceManagementWindowsAutopilotDeploymentProfile
