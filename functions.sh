#!/bin/bash

function create_user {
read -p "Enter the username:" username
sudo useradd -m $username
echo "user add successfully"
}

create_user
