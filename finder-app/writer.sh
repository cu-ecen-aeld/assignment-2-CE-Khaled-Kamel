#!/bin/bash
# <parameter1> full path to a file (including filename) on the filesystem, referred to below as writefile
# <parameter2> text string which will be written within this file, referred to below as writestr

if [ "$#" -ne 2 ]; then
	echo "ERROR: Expecting two parameters."
	echo "Usage: $0 <parameter1> <parameter2>"
	echo "<parameter1>: full path to a file (including filename) on the filesystem."
	echo "<parameter2>: text string which will be written within this file."

	exit 1
fi

mkdir -p "$(dirname "$1")"
echo "$2" > "$1"
echo "Successfully wrote to $1"
