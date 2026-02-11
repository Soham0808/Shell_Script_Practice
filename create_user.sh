#!/bin/bash

<< comment

hello
hi

comment

echo "======================Creating a User======================"

read -p "Enter the username:" username

read -p "Enter the password:" password

sudo useradd -m "$username"

echo -e "$password\n$password" | sudo passwd "$username"

echo "=============Creation of a user completed=================="

sudo userdel $username

echo "=============Deletion of a user completed=================="

cat /etc/passwd | grep $username | wc

echo "As wc is 0, the user is deleted"


