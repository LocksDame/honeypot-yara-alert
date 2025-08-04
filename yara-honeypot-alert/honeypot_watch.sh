#!/bin/bash

WATCHDIR=~/honeypot/monitor
LOGFILE=~/honeypot/logs/yara_hits.log
RULES=~/yara_rules/all_rules.yara  # vagy pontos fájlneved

echo "[*] Honeypot watcher elindult – figyeli: $WATCHDIR"
touch "$LOGFILE"

inotifywait -m -e create "$WATCHDIR" --format "%f" | while read FILE
do
    FULLPATH="$WATCHDIR/$FILE"
    echo "[+] Új fájl: $FULLPATH"
    
    yara "$RULES" "$FULLPATH" > /tmp/yara_result.txt 2> /tmp/yara_error.txt

    if [ -s /tmp/yara_result.txt ]; then
        echo "[!] YARA találat: $(date)" >> "$LOGFILE"
        cat /tmp/yara_result.txt >> "$LOGFILE"
        echo "----" >> "$LOGFILE"

        # Lokális figyelmeztetés popup
        notify-send "⚠️ YARA találat!" "Fájl: $FULLPATH"
        # Terminál üzenet minden felhasználónak
        wall "‼️ Honeypot riasztás: $(cat /tmp/yara_result.txt)"



        # E-mail opció (csak ha be van állítva mailutils)
EMAIL ="locksdame@locksdame.com"

        {
  echo "Subject: YARA ALERT – Honeypot"
  echo "From: $EMAIL"
  echo "To: $EMAIL"
  echo
  cat /tmp/yara_result.txt
} | msmtp predator.aj300@gmail.com

    elif [ -s /tmp/yara_error.txt ]; then
        echo "[x] YARA hiba: $(date)" >> "$LOGFILE"
        cat /tmp/yara_error.txt >> "$LOGFILE"
        echo "----" >> "$LOGFILE"
    else
        echo "[ ] Nincs találat: $FILE" >> "$LOGFILE"
    fi
done

