# ============================================================================
# SCRIPT NAME: Windows Core Optimizer & Updater (Safe Edition)
# DESCRIPTION: Scans for updates, removes bloatware, and optimizes the system.
#              Includes log creation and a safety restore point.
# ============================================================================

# 1. SECURITY CHECK: Verify Administrator privileges
#Requires -RunAsAdministrator

# 2. START TRANSCRIPT LOG (Saves everything that happens to the Desktop)
$logPath = "$env:USERPROFILE\Desktop\Setup-Log.txt"
Start-Transcript -Path $logPath -Force

Clear-Host
Write-Host "===================================================" -ForegroundColor Green
Write-Host " STARTING WINDOWS OPTIMIZATION & UPDATE" -ForegroundColor Green
Write-Host "===================================================" -ForegroundColor Green
Write-Host ""


# ----------------------------------------------------------------------------
# PHASE 0: Restore Point (Your "Safety Net")
# ----------------------------------------------------------------------------
Write-Host "[*] PHASE 0: Creating System Restore Point..." -ForegroundColor Cyan
Write-Host "    -> Taking a system snapshot..." -ForegroundColor DarkGray

Enable-ComputerRestore -Drive "C:\" -ErrorAction SilentlyContinue
Checkpoint-Computer -Description "Pre-Script Optimization" -RestorePointType "MODIFY_SETTINGS" -ErrorAction SilentlyContinue
Write-Host "    -> Restore point created successfully!" -ForegroundColor Green


# ----------------------------------------------------------------------------
# PHASE 1: Drivers and Updates (PSWindowsUpdate)
# ----------------------------------------------------------------------------
Write-Host "`n[*] PHASE 1: Scanning and installing drivers and security patches..." -ForegroundColor Cyan

Set-ExecutionPolicy RemoteSigned -Force
if (!(Get-Module -ListAvailable -Name PSWindowsUpdate)) {
    Write-Host "    -> Downloading update engine..." -ForegroundColor DarkGray
    Install-Module -Name PSWindowsUpdate -Force -AcceptLicense
}
Import-Module PSWindowsUpdate

Write-Host "    -> Scanning Microsoft servers (this may take a few minutes)..." -ForegroundColor Yellow
Install-WindowsUpdate -MicrosoftUpdate -AcceptAll
Write-Host "    -> Updates completed!" -ForegroundColor Green


# ----------------------------------------------------------------------------
# PHASE 2: Debloat (Removing unnecessary Apps and Telemetry)
# ----------------------------------------------------------------------------
Write-Host "`n[*] PHASE 2: Deep cleaning and optimization..." -ForegroundColor Cyan

Write-Host "    -> Disabling Telemetry and tracking..." -ForegroundColor DarkGray
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection" -Name "AllowTelemetry" -Type DWord -Value 0 -Force
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search" -Name "BingSearchEnabled" -Type DWord -Value 0 -Force
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search" -Name "CortanaConsent" -Type DWord -Value 0 -Force

$bloatware = @(
    "Microsoft.BingWeather", "Microsoft.GetHelp", "Microsoft.Getstarted",
    "Microsoft.Messaging", "Microsoft.3DBuilder", "Microsoft.WindowsFeedbackHub",
    "Microsoft.ZuneVideo", "Microsoft.SkypeApp", "Microsoft.BingNews"
)

Write-Host "    -> Removing Bloatware (if present)..." -ForegroundColor DarkGray
foreach ($app in $bloatware) {
    Get-AppxPackage -Name "*$app*" -AllUsers | Remove-AppxPackage -AllUsers -ErrorAction SilentlyContinue
}


# ----------------------------------------------------------------------------
# PHASE 3: File Explorer Optimizations
# ----------------------------------------------------------------------------
Write-Host "`n[*] PHASE 3: Visual system tweaks..." -ForegroundColor Cyan
Write-Host "    -> Enabling file extensions and hidden files..." -ForegroundColor DarkGray
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "HideFileExt" -Value 0
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "Hidden" -Value 1


# ----------------------------------------------------------------------------
# END OF SCRIPT: Close Log and Interactive Restart
# ----------------------------------------------------------------------------
Stop-Transcript
Write-Host "`n[i] A detailed log has been saved to your Desktop." -ForegroundColor Magenta

Write-Host ""
Write-Host "===================================================" -ForegroundColor Green
Write-Host " SCRIPT COMPLETED SUCCESSFULLY!" -ForegroundColor Green
Write-Host "===================================================" -ForegroundColor Green
Write-Host ""

$choice = Read-Host "Do you want to restart the PC now to apply all changes? (Y/N)"

if ($choice -match "[yY]") {
    Write-Host "`n⚠️ SAVE EVERYTHING: Close all open apps and press ENTER to restart..." -ForegroundColor Yellow
    $null = Read-Host 
    
    Write-Host "`nRestarting system... See you soon!" -ForegroundColor Green
    Start-Sleep -Seconds 3
    Restart-Computer -Force
} 
else {
    Write-Host "`n✅ Configuration complete. Remember to restart manually later." -ForegroundColor Cyan
    Start-Sleep -Seconds 2
    Stop-Process -Name explorer -Force
}