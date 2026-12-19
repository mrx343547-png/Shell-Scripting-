#!/bin/bash

<< usage
creates functions for sysytem information 
- RAM used
- Storage used 
- Top processes
usage

check_memory(){

	free -h | awk 'NR==2 {print $7}'
	echo
}


check_storage(){

	df -h | awk 'NR==2 {print $4}'
	echo
}

check_most_memory_consuming_process(){

	ps aux --sort=-%mem | awk 'NR==2 {print $1,$2,$4}'
	echo
}

show_details(){
	echo "=========SYSTEM DETAILS========="
	echo
	echo "Available Memory"
	check_memory
	echo "Available Storage"
	check_storage
	echo "Most Memory Intensive Process"
	check_most_memory_consuming_process

}

show_details


