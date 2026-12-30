#!/bin/bash

LOG_FILE="application.log"
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
echo "[$TIMESTAMP] [INFO] Application started" >> "$LOG_FILE"
echo "[$TIMESTAMP] [WARNING] High CPU usage detected" >> "$LOG_FILE"
echo "[$TIMESTAMP] [ERROR] Failed to connect to database" >> "$LOG_FILE"
echo "Log entries added to $LOG_FILE"
