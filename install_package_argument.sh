#!/bin/bash

<<comment
This script demonstrate installing package using argument and
create install_package function
comment

echo $1
install_package()
{
	sudo apt-get install $1 
	echo "install successfully......"


}

# function called
install_package
