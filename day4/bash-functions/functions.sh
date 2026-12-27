#!/bin/bash


#show_system_info() {
#	echo " ===== SYSTEM INFORMATION ===== "
#	echo "Current User: $(whoami)"
#	echo "Date: $(date)"
#	echo "Current Directory: $(pwd)"
#}

#show_system_info

check_service() {
	SERVICE="$1"

if [ -z "$SERVICE" ]
then echo "ERROR: Please provide a service name."
	return 1
fi


	echo "Checking service: $SERVICE"

if systemctl is-active --quiet "$SERVICE"
then echo "$SERVICE is running"
	return 0
else
	echo "$SERVICE is not running"
	return 1
fi
}

check_service nginx
NGINX_STATUS=$?
check_service cron
CRON_STATUS=$?

echo ""
echo " ===== HEALTH CHECK SUMMARY ===== "

echo "Nginx exit status: $NGINX_STATUS"
echo "Cron exit status: $CRON_STATUS"

if [ "$NGINX_STATUS" -eq 0 ] && [ "$CRON_STATUS" -eq 0 ]
then
	echo "Overall Status: Healthy"
else
	echo "Overall Status: Unhealthy"
fi
