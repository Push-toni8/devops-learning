#!/bin/bash


check_service(){
	SERVICE="$1"
	if ! systemctl cat "$SERVICE" >/dev/null 2>&1
	then
		return 2
	fi

	if systemctl is-active --quiet "$SERVICE"
        then
                return 0;
        else
                return 1;
        fi
}




#Service Health Check Using Arrays

SERVICES=("nginx" "cron" "ssh")

RUNNING=0
STOPPED=0
INVALID=0

echo "===== SERVICE HEALTH CHECK ====="
for SERVICE in "${SERVICES[@]}"
do
	if check_service "$SERVICE"
	then
		echo "$SERVICE is running"
		RUNNING=$((RUNNING + 1))
	else
		STATUS=$?
		case "$STATUS" in
			1) STOPPED=$((STOPPED + 1))
				echo "$SERVICE is not running"
				;;
			2) INVALID=$((INVALID +1 ))
				echo "$SERVICE is INVALID"
		 		;;
		esac
	fi
done

TOTAL=${#SERVICES[@]}

echo ""
echo " ===== SUMMARY ===== "
echo "Total Services: $TOTAL"
echo "RUNNING : $RUNNING"
echo "STOPPED : $STOPPED"
echo "INVALID : $INVALID"
