#! /bin/bash

# IF condition -> is use to check whether this or that 
# if -> then ->else 


a=10
b=20
 if [ $a -gt $b ]; then
	 echo "$a is Big "
 else    
	 echo "$b is Big "

 fi 

 if [ -f "/etc/passwd" ]; then 
	 echo "File Exists "
 else  
	 echo "File Not Exists "
 fi
