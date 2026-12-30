#!/bin/bash

LOG_FILE="application-monitor.log"
SERVICES=("nginx" "cron" "ssh" "mysql" "redis")
RUNNING=0
STOPPED=0
INVALID=0

log_message() {
    TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
    echo "[$TIMESTAMP] $1" >> "$LOG_FILE"
}

check_service() {
    SERVICE="$1"

    if ! systemctl cat "$SERVICE" &> /dev/null 2>&1
     then
        echo "Invalid service: $SERVICE"
        log_message "[ERROR] Invalid service: $SERVICE"
        INVALID=$((INVALID + 1))
    elif systemctl is-active --quiet "$SERVICE"
     then
        echo "Service is running: $SERVICE"
        log_message "[INFO] Service is running: $SERVICE"
        RUNNING=$((RUNNING + 1))
    else
        echo "Service is stopped: $SERVICE"
        log_message "[WARNING] Service is stopped: $SERVICE"
        STOPPED=$((STOPPED + 1))
    fi
}

echo " ===== APPLICATION HEALTH MONITOR ====="
for SERVICE in "${SERVICES[@]}"
do
    check_service "$SERVICE"
done

TOTAL=${#SERVICES[@]}
echo ""
echo " ===== HEALTH CHECK SUMMARY ====="
echo "Total Services: $TOTAL"
echo "Running Services: $RUNNING"
echo "Stopped Services: $STOPPED"
echo "Invalid Services: $INVALID"

log_message "[SUMMARY] Total Services: $TOTAL, Running: $RUNNING, Stopped: $STOPPED, Invalid: $INVALID"