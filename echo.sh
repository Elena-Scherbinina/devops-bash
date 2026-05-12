#!/bin/bash
# Take a command line parameter and echo it out
if [ -z "$1" ]; then
   echo "No arguments"
else
   echo $1
fi
