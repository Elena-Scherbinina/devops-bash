#!/bin/bash
# Take in a number on the command line, print even if it is an even number, print odd if it is an odd number. 

if [ -z "$1" ]; then
   echo "The number is not passed"
elif [ $(($1 % 2)) -eq 0 ]; then
   echo "$1 is even"
else
   echo "$1 is odd"
fi
