#!/bin/bash
# Adds 3 to a number passed as argument

add_three() {
   echo "$(($1 + 3))"
}

if [ -z "$1" ]; then
   echo "No arguments"
# Check if $1 is NOT a number (positive integer)
elif [[ ! $1 =~ ^[0-9]+$ ]]; then
    echo "Error: '$1' is not a number"
else
   add_three "$1"	
fi

