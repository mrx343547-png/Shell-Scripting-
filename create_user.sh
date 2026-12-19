#!/bin/bash

<< usage
- take user name as input
- take password as input
- create the user
usage

#function defination 
create_user() {
read -p "Enter the user name:" username
read -p "Enter the password:" password
if id "$username" >/dev/null 2>&1; then
	echo "The user $username exist."
	exit 1 
else
	echo "The user $username is not exist and will be created.."
sudo useradd -m $username -p $password
fi
echo "user $username added successfully..."
}

#function calling
create_user
create_user


