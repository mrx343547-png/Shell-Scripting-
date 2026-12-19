#!/bin/bash 

# define an array 

MyArray=( 1 2 hello "Hey Micky" 25.5 )

echo "${MyArray[1]}"
echo "${MyArray[5]}"
echo "${MyArray[3]}"
echo "this is all value in the array :-  ${MyArray[*]}"
echo 
# Indexing in array 

echo "Value from index 0-2 is :- ${MyArray[*]:0:2}"
echo

# Update or add element in array

MyArray+=( ritesh 5 9 pande )
echo "My new array is :- ${MyArray[*]}"
echo
# Modify element 

MyArray[2]=joyboy

echo "modified element at index 2 is :- ${MyArray[2]}"
echo
# delete and element from array

unset MyArray[6]
echo "after deleting an element :- ${MyArray[*]}"
echo

