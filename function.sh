#!/bin/bash

# this script demonstrate the use of function in shell scripting

install_package()
{
	read -p "Enter Package Namde:" package_name
	sudo apt-get install $package_name
}
	

# ram called the haldi function
install_package

