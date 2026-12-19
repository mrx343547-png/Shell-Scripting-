#!/bin/bash

# This Script can input multiple users 

<<comment   
This is a script that can take multiple user inputs
and create multiple user 
use wisely
comment


for i in {1..5}
do
	read -p " Enter the user name : " $user_name
	sudo  useradd -m $user
	echo " user $usre_name is successfully add "

done


