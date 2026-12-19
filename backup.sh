#!/bin/bash

<< COMMENT
This script is for backup with 5 days rotation

usage:
     ./backup.sh <path to your source> <path to backup folder>
COMMENT
	set -e
function display_usage {
	 echo "ssh -i "R.pem" ubuntu@ec2-52-39-225-107.us-west-2.compute.amazonaws.com"
 }
 

if [ $# -eq 0 ]; then
	display_usage
fi

source_dir=$1
timestamp=$(date '+%Y-%m-%d-%H-%M-%S')
backup_dir=$2

function create_backup {
	zip -r "${backup_dir}/backup_${timestamp}.zip" "${source_dir}"
	if [ $? -eq 0 ]; then
		echo "backup genrate successfully..${timetamp}"
	fi
}
create_backup
