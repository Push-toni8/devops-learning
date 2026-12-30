#!/bin/bash

FILE="string-bas.sh"
if [ -f "$FILE" ] 
then
	echo "File exists: $FILE"
else
	echo "File doesn't exist: $FILE"
fi

echo ""
echo " ===== DIRECTORY CHECK ====="
DIR=".."
if [ -d "$DIR" ] 
then
	echo "Directory exists: $DIR"
else
	echo "Directory doesn't exist: $DIR"
fi

echo ""
echo " ===== FILE PERMISSION CHECK ====="
FILE="empty.txt"
if [ -r "$FILE" ] 
then
	echo "File is readable: $FILE"
else
	echo "File is not readable: $FILE"
fi

if [ -w "$FILE" ] 
then
	echo "File is writable: $FILE"
else
	echo "File is not writable: $FILE"
fi

if [ -x "$FILE" ] 
then
	echo "File is executable: $FILE"
else
	echo "File is not executable: $FILE"
fi

if [ -s "$FILE" ] 
then
	echo "File is not empty: $FILE"
else
	echo "File is empty: $FILE"
fi