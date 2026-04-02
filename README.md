# 🚀 Windows Core Optimizer & Updater (Safe Edition)

[🇮🇹 Leggi in Italiano](README.md)

This is a PowerShell script designed to automate the optimization and updating of Windows 10 and Windows 11. It is built with a strong focus on **user safety**: before making any changes, it creates a system restore point and saves a complete transcript log to your Desktop.

## ⚙️ Features
- 🔄 **Updates:** Scans for and installs the latest Windows updates and missing hardware drivers.
- 🧹 **Debloat:** Disables Microsoft telemetry and removes unnecessary pre-installed apps (Bloatware).
- 📁 **UI Tweaks:** Enables file extensions and shows hidden files in Explorer.
- 🛡️ **Safety First:** Automatically creates a System Restore Point before making changes.
- 📝 **Logging:** Generates a transcript text file on your Desktop detailing all operations.

## 🛠️ How to Use

This is a **PowerShell** script and will not work in the classic Command Prompt. You have two ways to run it:

### Method 1: Run the File (Recommended)
1. Download the `Setup-Windows-EN.ps1` file to your PC (e.g., to your Desktop).
2. Open the Start menu, search for **PowerShell**, right-click it, and select **Run as administrator**.
3. Navigate to the folder where you saved the file (e.g., type `cd C:\Users\YourName\Desktop`).
4. Run the script by typing: `.\Setup-Windows-EN.ps1` and press Enter.
*(Note: If Windows blocks the execution, type `Set-ExecutionPolicy Bypass -Scope Process -Force` and try again).*

### Method 2: Copy and Paste (Using PowerShell ISE)
If you prefer not to download files and want to paste the code manually:
1. Open the Start menu, search for **Windows PowerShell ISE**, right-click it, and select **Run as administrator**.
2. Click the white "New Script" icon in the top left corner.
3. Copy the entire code from GitHub and paste it into the white scripting pane at the top.
4. Press **F5** (or the green "Run Script" button) to start the optimization.

## 🆘 Troubleshooting
If you notice that a driver (e.g., audio or Wi-Fi) is not working correctly after the update, don't panic. You can use the "time machine" built into the script:
1. Open the Start menu, type **Create a restore point**, and press Enter.
2. Click on **System Restore...** and then click *Next*.
3. You will find a restore point named **"Pre-Script Optimization"**.
4. Select it, click *Next*, and then *Finish*. Your PC will restart and revert exactly to the state it was in right before running the script, without affecting your personal files!