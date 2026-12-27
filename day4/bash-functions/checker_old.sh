#!/bin/bash


#Function to check service status

check_service() {
	SERVICE="$1"

	if systemctl is-active --quiet "$SERVICE"
	then
		echo " [OK] $SERVICE is running"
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
	exit 1
fi

#Initialize Counters


RUNNING=0
STOPPED=0

echo "===== SERVICE HEALTH REPORT ====="
echo ""

#Check every supplied service

for SERVICE in "$@"
do
	if check_service "$SERVICE"
	then
		RUNNING=$(RUNNING + 1)
	else
		STOPPED=$(STOPPED + 1)
	fi
done

#Generate Summary

Total=$#

echo ""

echo "===== SUMMARY ====="
echo "Total services checked: $TOTAL"
echo "Running: $RUNNING"
echo "Not Running: $STOPPED"

if [ "$STOPPED" -eq 0 ]
then 
	echo "Overall Status: Healthy"
else
	echo "Overall Status: Unhealthy"

fi

