#!/bin/bash


#Function to check service status

check_service() {
	SERVICE="$1"

	if ! systemctl cat "$SERVICE" >/dev/null 2>&1
	then
		echo "[ERROR] $SERVICE does not exist"
		return 2
	fi
	if
		systemctl is-active --quiet "$SERVICE"
	then
		echo "[OK] $SERVICE is running"
		return 0
	else
		echo " [ALERT] $SERVICE is not running"
		return 1

	fi
}

#Validate input


if [ "$#" -eq 0 ]
then
	echo "Usage: $0 service1 service2 service3"
	exit 2
fi

#Initialize Counters


RUNNING=0
STOPPED=0
INVALID=0

echo "===== SERVICE HEALTH REPORT ====="
echo ""

#Check every supplied service

for SERVICE in "$@"
do
	if check_service "$SERVICE"
	then
		RUNNING=$((RUNNING + 1))
	else
		STATUS=$?
	case "$STATUS" in
		1)
			STOPPED=$((STOPPED + 1))
			;;
		2)
			INVALID=$((INVALID + 1))
			;;
	esac
	fi
done

#Generate Summary

TOTAL=$#

echo ""

echo "===== SUMMARY ====="
echo "Total services checked: $TOTAL"
echo "Running: $RUNNING"
echo "Not Running: $STOPPED"
echo "Invalid Services: $INVALID"

if [ "$STOPPED" -eq 0 ] && [ "$INVALID" -eq 0 ]
then 
	echo "Overall Status: Healthy"
	exit 0
elif [ "$INVALID" -gt 0 ]
then
	echo "Overall Status: INVALID SERVICE CONFIGURATION"
	exit 2
else
	echo "Overall Status: Unhealthy"
	exit 1

fi

