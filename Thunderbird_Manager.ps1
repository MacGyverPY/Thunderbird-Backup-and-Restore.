# ==========================================================
#  Title : Thunderbird Backup & Restore Manager
#  Author: Macr
#  Version: 1.0
#  Purpose: Back up or restore Thunderbird profiles,
#           accounts, mail, and saved passwords.
# ==========================================================

# === Settings ===
$BackupRoot = "C:\Backups\Thunderbird"   # change this if desired
$ProfilePath = "$env:APPDATA\Thunderbird"

# === Functions ===

function Backup-Thunderbird {
    Write-Host "`n[1/3] Preparing to back up Thunderbird..." -ForegroundColor Yellow

    if (!(Test-Path $ProfilePath)) {
        Write-Host "Thunderbird profile not found at $ProfilePath" -ForegroundColor Red
        Pause; return
    }

    $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
    $dest = Join-Path $BackupRoot ("Thunderbird_Backup_$timestamp")

    # Ensure destination folder exists
    New-Item -ItemType Directory -Force -Path $dest | Out-Null

    # Close Thunderbird
    Get-Process thunderbird -ErrorAction SilentlyContinue | Stop-Process -Force

    Write-Host "[2/3] Copying profile files..." -ForegroundColor Yellow
    Copy-Item -Path $ProfilePath -Destination $dest -Recurse -Force

    Write-Host "[3/3] Backup complete!" -ForegroundColor Green
    Write-Host "Saved to: $dest" -ForegroundColor Cyan
    Pause
}

function Restore-Thunderbird {
    Write-Host "`n=== Restore Thunderbird ===" -ForegroundColor Cyan

    # Find available backups
    if (!(Test-Path $BackupRoot)) {
        Write-Host "No backup directory found at $BackupRoot" -ForegroundColor Red
        Pause; return
    }

    $backups = Get-ChildItem -Path $BackupRoot -Directory | Sort-Object Name -Descending
    if ($backups.Count -eq 0) {
        Write-Host "No backups found." -ForegroundColor Red
        Pause; return
    }

    Write-Host "Select a backup to restore:`n" -ForegroundColor Yellow
    for ($i = 0; $i -lt $backups.Count; $i++) {
        Write-Host "[$($i+1)] $($backups[$i].Name)"
    }

    $choice = Read-Host "`nEnter number to restore"
    if ($choice -match '^\d+$' -and $choice -ge 1 -and $choice -le $backups.Count) {
        $selected = $backups[$choice-1].FullName
    } else {
        Write-Host "Invalid selection." -ForegroundColor Red
        Pause; return
    }

    # Stop Thunderbird
    Get-Process thunderbird -ErrorAction SilentlyContinue | Stop-Process -Force

    # Backup any current profile just in case
    if (Test-Path $ProfilePath) {
        $ts = Get-Date -Format "yyyyMMdd_HHmmss"
        Rename-Item -Path $ProfilePath -NewName ("Thunderbird_beforeRestore_$ts") -Force
    }

    Write-Host "`nRestoring from: $selected" -ForegroundColor Yellow
    Copy-Item -Path $selected -Destination $ProfilePath -Recurse -Force

    if (Test-Path $ProfilePath) {
        Write-Host "`nRestore complete!" -ForegroundColor Green
        Write-Host "Profile restored to: $ProfilePath" -ForegroundColor Cyan
    } else {
        Write-Host "Restore failed." -ForegroundColor Red
    }
    Pause
}

# === Main Menu ===
Clear-Host
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "   BBC - Thunderbird Backup & Restore Manager " -ForegroundColor White
Write-Host "=============================================`n" -ForegroundColor Cyan
Write-Host "[1] Backup Thunderbird"
Write-Host "[2] Restore Thunderbird"
Write-Host "[3] Exit`n"

$opt = Read-Host "Select an option (1-3)"

switch ($opt) {
    "1" { Backup-Thunderbird }
    "2" { Restore-Thunderbird }
    "3" { Write-Host "Exiting..." -ForegroundColor Gray; exit }
    default { Write-Host "Invalid option." -ForegroundColor Red; Pause }
}
