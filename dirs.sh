#!/bin/bash
# Lists contents of a directory if it exists

DIR="$1"    #"/path/to/your/directory"
if [ -z "$1" ]; then
   echo "No arguments"
else
   [ -d "$DIR" ] && ls -la "$DIR" || echo "Directory does not exist"
fi
