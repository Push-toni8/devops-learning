#! /bin/bash

echo "Enter your Application Name: "
read APP_NAME

echo "Enter your Application Environment: "
read ENV_NAME

echo "Enter your Application PORT: "
read APP_PORT

if [ "$ENV_NAME" = "Production" ]
        then 
	    	echo "Warning: Production environment is selected"
	elif [ "$ENV_NAME" = "SYT" ]
		then echo "Non-Prod[SYT]  environment is selected."
	elif [ "$ENV_NAME" = "INT" ]
               then echo "Non-Prod[INT]  environment is selected."
	else
		echo "Please enter a valid Environment Name."
		exit 1
fi


if [ "$APP_PORT" -eq 443 ]
then 
	echo " Application is using standard HTTPS port"
elif [ "$APP_PORT" -eq 80 ]
then
	echo " Application is using standard HTTP port"
else
	echo " Application is using custom port."
fi

# APP_NAME="Nginx"
# ENV_NAME="Production"
# APP_PORT="8080"
echo""
echo "=====APPLICATION DETAILS====="
echo "Application : $APP_NAME"
echo "Environment : $ENV_NAME"
echo "PORT : $APP_PORT"
