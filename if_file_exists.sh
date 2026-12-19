#!/bin/bash

#This script demonstrate if file is exits of not

if [ $# -eq 0 ]
then
	echo "Please pass a file an argument"
	echo "Usage: ./if_file_exisits.sh <file_path>"
	exit 1
fi

if [ -f $1 ]
then
	echo "file  is  exist"
else
	echo "file  is not exist <file_path"
	exit 1
fi

