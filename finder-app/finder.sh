#!/bin/bash
if [ "$#" -ne 2 ]; then
   echo "Error: Expecting 2 arguments."
   echo "Usage: $0 dir str"
   echo "dir: directory to be serached."
   echo "str: pattern to search in all files in dir."

   exit 1
fi

X=$(find -L "$1" -type f | wc -l);
Y=$(find -L "$1" -type f -print0 | xargs -0 grep "$2" | wc -l );
echo "The number of files are ${X} and the number of matching lines are ${Y}"
