#!/bin/bash

SERVICES=("nginx" "cron" "ssh")

echo " ===== SERVICES LIST ===== "

echo "First Service: ${SERVICES[0]}"
echo "Second Service: ${SERVICES[1]}"
echo "Third Service: ${SERVICES[2]}"

echo "Total Services: ${#SERVICES[@]}"

echo ""
echo " ===== LOOP THROUGH SERVICES ===== "

for SERVICE in "${SERVICES[@]}"
do
	echo "Checking Service: $SERVICE"
done

echo ""

echo " ===== ARRAY INDEXES ===== "
for INDEX in "${!SERVICES[@]}"
do
	echo "Index: $INDEX | Service: ${SERVICES[$INDEX]}"
done
