#!/bin/bash


echo " ##### NGINX MONITOR ##### "

while true
do
	echo " ##### NGINX HEALTH CHECK ##### "

if systemctl is-active --quiet nginx
then echo " Nginx is running "
else echo " Alert! Nginx is not running "
fi
echo " Next check in 5 seconds..."

echo ""
sleep 5
done

