#!/bin/bash

<<comment 
 This Script for installing packages if it is exist then
 install the package 
comment

read -p "Enter The Package Name : " PACKAGE_NAME

echo " Checking if package is already installed ..."
if dpkg -s $PACKAGE_NAME >/dev/null 2>&1 ; then
	echo " $PACKAGE_NAME is already installed... "
	exit 1
else  
	echo " contnuing installation .... "
fi
echo " UpdaEing and Installing Package " $PACKAGE_NAME
sudo apt-get update 
sudo apt install $PACKAGE_NAME  -y

read -p "Enter The Survice Name : " SERVICE_NAME 
sudo systemctl start $SERVICE_NAME
systemctl status $SERVICE_NAME


