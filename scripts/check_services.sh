#!/bin/bash

SERVER_IP="192.168.56.20"
LOG_FILE="check_services.log"

echo "===== Vérification du $(date) =====" >> "$LOG_FILE"

if ping -c 2 "$SERVER_IP" > /dev/null 2>&1; then
    echo "[OK] Ping vers $SERVER_IP" >> "$LOG_FILE"
else
    echo "[ERREUR] Ping impossible vers $SERVER_IP" >> "$LOG_FILE"
fi

if nc -z "$SERVER_IP" 22 > /dev/null 2>&1; then
    echo "[OK] Port SSH 22 accessible" >> "$LOG_FILE"
else
    echo "[ERREUR] Port SSH 22 inaccessible" >> "$LOG_FILE"
fi

if curl -s --max-time 5 "http://$SERVER_IP" > /dev/null; then
    echo "[OK] Service HTTP accessible" >> "$LOG_FILE"
else
    echo "[ERREUR] Service HTTP inaccessible" >> "$LOG_FILE"
fi

echo "" >> "$LOG_FILE"
