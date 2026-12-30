#!/bin/bash

LOG_FILE="application.log"

echo "Starting application logging....."

if ! touch "$LOG_FILE"
then
	echo "ERROR: Cannot create or access log file" >&2
	exit 1
fi

echo "Log file is accessible."
