#!/bin/bash


echo " ===== NGINX HEALTH ====="

if systemctl is-active --quiet nginx
then echo "STATUS: Nginx is running."
	exit 0
else echo "ALERT! Nginx is not running."
	exit 1
fi
