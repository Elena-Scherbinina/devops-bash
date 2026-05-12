#!/bin/bash
# Assignment Description:
# Takes 3 arguments : text ($1), folder name ($2), and count ($3).
# Fails if folder exists. Otherwise, creates folder and 
# writes $1 into $3 number of files named file1.txt...fileN.txt.

# 1. Check that it is 3 command line arguments
if [ "$#" -ne 3 ]; then
   echo "Usage: $0 [arg1] [arg2] [arg3]"
   exit 1
fi

# 2. Check if folder already exists
if [ -d "$2" ]; then
    echo "Error: Folder '$2' already exists."
    exit 1
fi

# 3. Validate that $3 is a number between 2 and 8
if [[ $3 =~ ^[0-9]+$ ]] && (( $3 >= 2 && $3 <= 8 )); then
    echo ":$3 is a positive integer between 2 and 8."
    echo "Creating subfolder: $2"
    mkdir -p "$2"
    # Loop from 1 up to the number provided in $3
    for (( i=1; i<=$3; i++ ))
    do
        # Write the text into file1.txt, file2.txt, etc.
        echo "$1" > "$2/file$i.txt"
    done
else
    echo "Error: $3 is not a positive integer between 2 and 8."
fi
