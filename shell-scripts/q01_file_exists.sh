#!/bin/bash
# Q1: File existence checker
read -p "Enter filename: " file
if [ -f "$file" ]; then
    echo "File '$file' exists."
    echo "Size       : $(stat -c %s "$file") bytes"
    echo "Permissions: $(stat -c %A "$file") ($(stat -c %a "$file"))"
else
    echo "File '$file' does not exist."
fi
