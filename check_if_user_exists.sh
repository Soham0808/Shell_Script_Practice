#!/bin/bash

read -p "Enter the user name that you want to ckeck" username

 count=$(cat /etc/passwd | grep $username | wc | awk '{print $1}')

echo "$count"

if [ $count == 0 ];
then
	echo "user doesnot exists"
else 
	echo "user exists"
fi



