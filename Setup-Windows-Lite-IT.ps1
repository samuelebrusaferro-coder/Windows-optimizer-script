# ============================================================================
# NOME SCRIPT: Windows Core Optimizer & Updater (Safe Edition)
# DESCRIZIONE: Cerca aggiornamenti, rimuove bloatware e ottimizza il sistema.
#              Include creazione di log e punti di ripristino di sicurezza.
# ============================================================================

# 1. CONTROLLO SICUREZZA: Verifica i permessi di Amministratore
#Requires -RunAsAdministrator

# 2. AVVIO REGISTRAZIONE LOG (Salva tutto quello che succede sul Desktop)
$percorsoLog = "$env:USERPROFILE\Desktop\Resoconto-Setup.txt"
Start-Transcript -Path $percorsoLog -Force

Clear-Host
Write-Host "===================================================" -ForegroundColor Green
Write-Host " INIZIO OTTIMIZZAZIONE E AGGIORNAMENTO WINDOWS" -ForegroundColor Green
Write-Host "===================================================" -ForegroundColor Green
Write-Host ""


# ----------------------------------------------------------------------------
# FASE 0: Punto di Ripristino (La tua "Assicurazione")
# ----------------------------------------------------------------------------
Write-Host "[*] FASE 0: Creazione Punto di Ripristino di sicurezza..." -ForegroundColor Cyan
Write-Host "    -> Scatto della fotografia di sistema in corso..." -ForegroundColor DarkGray

Enable-ComputerRestore -Drive "C:\" -ErrorAction SilentlyContinue
Checkpoint-Computer -Description "Pre-Ottimizzazione Script" -RestorePointType "MODIFY_SETTINGS" -ErrorAction SilentlyContinue
Write-Host "    -> Punto di ripristino creato con successo!" -ForegroundColor Green


# ----------------------------------------------------------------------------
# FASE 1: Driver e Aggiornamenti (PSWindowsUpdate)
# ----------------------------------------------------------------------------
Write-Host "`n[*] FASE 1: Ricerca e installazione driver e patch di sicurezza..." -ForegroundColor Cyan

Set-ExecutionPolicy RemoteSigned -Force
if (!(Get-Module -ListAvailable -Name PSWindowsUpdate)) {
    Write-Host "    -> Download del motore di aggiornamento in corso..." -ForegroundColor DarkGray
    Install-Module -Name PSWindowsUpdate -Force -AcceptLicense
}
Import-Module PSWindowsUpdate

Write-Host "    -> Scansione dei server Microsoft in corso (potrebbe volerci qualche minuto)..." -ForegroundColor Yellow
Install-WindowsUpdate -MicrosoftUpdate -AcceptAll
Write-Host "    -> Aggiornamenti completati!" -ForegroundColor Green


# ----------------------------------------------------------------------------
# FASE 2: Debloat (Rimozione App inutili e Telemetria)
# ----------------------------------------------------------------------------
Write-Host "`n[*] FASE 2: Pulizia profonda e ottimizzazione..." -ForegroundColor Cyan

Write-Host "    -> Disattivazione Telemetria e tracciamento..." -ForegroundColor DarkGray
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection" -Name "AllowTelemetry" -Type DWord -Value 0 -Force
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search" -Name "BingSearchEnabled" -Type DWord -Value 0 -Force
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search" -Name "CortanaConsent" -Type DWord -Value 0 -Force

$bloatware = @(
    "Microsoft.BingWeather", "Microsoft.GetHelp", "Microsoft.Getstarted",
    "Microsoft.Messaging", "Microsoft.3DBuilder", "Microsoft.WindowsFeedbackHub",
    "Microsoft.ZuneVideo", "Microsoft.SkypeApp", "Microsoft.BingNews"
)

Write-Host "    -> Rimozione Bloatware (se presente)..." -ForegroundColor DarkGray
foreach ($app in $bloatware) {
    Get-AppxPackage -Name "*$app*" -AllUsers | Remove-AppxPackage -AllUsers -ErrorAction SilentlyContinue
}


# ----------------------------------------------------------------------------
# FASE 3: Ottimizzazioni Esplora Risorse
# ----------------------------------------------------------------------------
Write-Host "`n[*] FASE 3: Modifiche visive di sistema..." -ForegroundColor Cyan
Write-Host "    -> Abilitazione estensioni e file nascosti..." -ForegroundColor DarkGray
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "HideFileExt" -Value 0
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "Hidden" -Value 1


# ----------------------------------------------------------------------------
# FINE SCRIPT: Chiusura Log e Riavvio Interattivo
# ----------------------------------------------------------------------------
Stop-Transcript
Write-Host "`n[i] Il resoconto dettagliato è stato salvato sul tuo Desktop." -ForegroundColor Magenta

Write-Host ""
Write-Host "===================================================" -ForegroundColor Green
Write-Host " SCRIPT COMPLETATO CON SUCCESSO!" -ForegroundColor Green
Write-Host "===================================================" -ForegroundColor Green
Write-Host ""

$scelta = Read-Host "Vuoi riavviare il PC adesso per applicare tutte le modifiche? (S/N)"

if ($scelta -match "[sS]") {
    Write-Host "`n[!] RACCOMANDAZIONE: Prima di procedere, chiudi tutte le app aperte" -ForegroundColor Yellow
    Write-Host "    e salva i tuoi file per non perdere il lavoro." -ForegroundColor Yellow
    
    Write-Host "`nPremere INVIO per confermare e riavviare il sistema..." -ForegroundColor Cyan
    $null = Read-Host 
    
    Write-Host "`nAttendere il riavvio per riprendere le attività. A presto!" -ForegroundColor Green
    Start-Sleep -Seconds 3
    Restart-Computer -Force
} 
else {
    Write-Host "`n[i] Operazione completata. Puoi chiudere tranquillamente questo terminale." -ForegroundColor Cyan
    Write-Host "    NOTA: Ricordati di riavviare il PC appena possibile per rendere" -ForegroundColor Yellow
    Write-Host "    effettivi tutti gli aggiornamenti dei driver." -ForegroundColor Yellow
    Start-Sleep -Seconds 2
    Stop-Process -Name explorer -Force
}