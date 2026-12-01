#!/bin/bash
# Q3: Check if Linux user exists
read -p "Enter username: " user
if id "$user" &>/dev/null; then
    echo "User '$user' exists."
    echo "UID          : $(id -u "$user")"
    echo "Primary group: $(id -gn "$user") (GID $(id -g "$user"))"
else
    echo "User '$user' does not exist."
fi
