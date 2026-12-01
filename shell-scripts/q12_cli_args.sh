#!/bin/bash
# Q12: Command-line argument validation
if [ $# -ne 2 ]; then
    echo "Usage: $0 <username> <environment>"
    echo "Example: $0 alice prod"
    exit 1
fi
echo "Username   : $1"
echo "Environment: $2"
