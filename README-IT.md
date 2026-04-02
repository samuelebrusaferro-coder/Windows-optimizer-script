# 🚀 Windows Core Optimizer & Updater (Safe Edition)

[🇬🇧 Read this in English](README-EN.md)

Questo è uno script PowerShell progettato per automatizzare l'ottimizzazione e l'aggiornamento di Windows 10 e Windows 11. È stato scritto con un focus particolare sulla **sicurezza dell'utente**: prima di effettuare qualsiasi modifica, crea un punto di ripristino e salva un resoconto completo sul Desktop.

## ⚙️ Cosa fa questo script?
- 🔄 **Aggiornamenti:** Cerca e installa gli ultimi aggiornamenti di Windows e i driver hardware mancanti.
- 🧹 **Debloat:** Disattiva la telemetria Microsoft e rimuove le app preinstallate inutili (Bloatware).
- 📁 **Ottimizzazione UI:** Abilita la visualizzazione delle estensioni dei file e degli elementi nascosti.
- 🛡️ **Sicurezza:** Crea automaticamente un Punto di Ripristino prima di iniziare.
- 📝 **Log:** Genera un file di testo sul Desktop con il resoconto di tutte le operazioni.

## 🛠️ Istruzioni per l'uso

Questo script è scritto in **PowerShell** e non funziona nel classico Prompt dei comandi. Hai due metodi per eseguirlo:

### Metodo 1: Esecuzione del file (Consigliato)
1. Scarica il file `Setup-Windows-IT.ps1` sul tuo PC (es. sul Desktop).
2. Apri il menu Start, cerca **PowerShell**, fai clic destro e scegli **Esegui come amministratore**.
3. Naviga nella cartella dove hai salvato il file (es. digita `cd C:\Utenti\TuoNome\Desktop`).
4. Esegui lo script digitando: `.\Setup-Windows-IT.ps1` e premi Invio.
*(Nota: Se Windows blocca l'esecuzione, digita `Set-ExecutionPolicy Bypass -Scope Process -Force` e riprova).*

### Metodo 2: Copia e Incolla (Tramite PowerShell ISE)
Se preferisci non scaricare file e vuoi incollare il codice manualmente:
1. Apri il menu Start, cerca **Windows PowerShell ISE**, fai clic destro e scegli **Esegui come amministratore**.
2. Clicca sull'icona del foglio bianco in alto a sinistra per creare un "Nuovo Script".
3. Copia tutto il codice da GitHub e incollalo nel riquadro bianco in alto.
4. Premi il tasto **F5** (o il pulsante verde "Esegui script" in alto) per avviare l'ottimizzazione.

## 🆘 Risoluzione dei Problemi
Se dopo l'aggiornamento noti che un driver (es. l'audio o il Wi-Fi) non funziona bene, non farti prendere dal panico. Puoi usare la "macchina del tempo" integrata nello script:
1. Apri il menu Start e scrivi **Crea un punto di ripristino**, poi premi Invio.
2. Clicca su **Ripristino configurazione di sistema...** e fai clic su *Avanti*.
3. Troverai un salvataggio chiamato **"Pre-Ottimizzazione Script"**.
4. Selezionalo, clicca *Avanti* e poi *Fine*. Il PC si riavvierà e tornerà esattamente allo stato in cui era prima di eseguire lo script, senza toccare i tuoi file personali!