#!/bin/bash
# Q2: Create directory if it does not exist
read -p "Enter directory path: " dir
if [ -d "$dir" ]; then
    echo "Directory '$dir' already exists. No changes made."
else
    mkdir -p "$dir" && echo "Directory '$dir' created."
fi
