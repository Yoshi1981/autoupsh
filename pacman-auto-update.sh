#!/bin/bash

# Pacman Auto Update
# Simple script to update automatically pacman packages at a fixed time with logging, cache cleanup, and kernel reboot

# Timing, Log & Cache Settings
TARGET_TIME="03:00"                             # Gewünschte Uhrzeit im 24h-Format (HH:MM)
CHECK_COOLDOWN=30                               # Sekunden - Prüfintervall für die Uhrzeit
LOG_FILE="/var/log/pacman-auto-update.log"      # Pfad zur Log-Datei
MAX_LOG_LINES=1000                              # Maximale Zeilenanzahl in der Log-Datei
KEEP_CACHE_VERSIONS=3                           # Anzahl der alten Paketversionen, die behalten werden sollen
AUTO_REBOOT_ON_KERNEL=true                      # Bei Kernel-Update automatisch neu starten (true/false)
LAST_RUN_DATE=""                                # Speichert das Datum des letzten Updates

# Update-Befehl mit -Syyu
UPDATE_COMMAND=(sudo pacman -Syyu --noconfirm)

# Hilfsfunktion für Log-Einträge
log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

# Hilfsfunktion zum Kürzen der Log-Datei
trim_log() {
    if [[ -f "$LOG_FILE" ]]; then
        tail -n "$MAX_LOG_LINES" "$LOG_FILE" > "${LOG_FILE}.tmp" && mv "${LOG_FILE}.tmp" "$LOG_FILE"
    fi
}

log_message "=== Dienst gestartet (Ziel-Uhrzeit: $TARGET_TIME) ==="
trim_log

# Loop Checking for Target Time
while true; do
    CURRENT_TIME=$(date +%H:%M)
    CURRENT_DATE=$(date +%Y-%m-%d)

    if [[ "$CURRENT_TIME" == "$TARGET_TIME" && "$LAST_RUN_DATE" != "$CURRENT_DATE" ]]; then
        log_message "Starte System-Update (-Syyu)..."
        
        # Führt Update aus und schreibt Ausgabe + Fehler ins Log
        if "${UPDATE_COMMAND[@]}" >> "$LOG_FILE" 2>&1; then
            log_message "Update erfolgreich abgeschlossen."
            
            # Paketcache bereinigen, falls paccache installiert ist
            if command -v paccache &> /dev/null; then
                log_message "Bereinige Paketcache (behalte letzte $KEEP_CACHE_VERSIONS Versionen)..."
                sudo paccache -rk "$KEEP_CACHE_VERSIONS" >> "$LOG_FILE" 2>&1
                sudo paccache -ruk0 >> "$LOG_FILE" 2>&1
                log_message "Paketcache erfolgreich bereinigt."
            else
                log_message "HINWEIS: paccache nicht gefunden. Bitte 'pacman-contrib' installieren."
            fi

            # Prüfen, ob der laufende Kernel durch ein Update ersetzt wurde
            RUNNING_KERNEL=$(uname -r)
            if [[ "$AUTO_REBOOT_ON_KERNEL" == "true" && ! -d "/usr/lib/modules/$RUNNING_KERNEL" ]]; then
                log_message "Kernel-Update erkannt (laufender Kernel $RUNNING_KERNEL wurde aktualisiert). Starte System in 10 Sekunden neu..."
                trim_log
                sleep 10
                sudo systemctl reboot
            fi
        else
            log_message "FEHLER: Update wurde mit Exit-Code $? abgebrochen."
        fi
        
        trim_log
        LAST_RUN_DATE="$CURRENT_DATE"
    fi

    sleep $CHECK_COOLDOWN
done
