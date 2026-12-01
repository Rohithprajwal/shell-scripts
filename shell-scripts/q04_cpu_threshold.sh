#!/bin/bash
# Q4: CPU threshold checker
read -p "Enter CPU utilization (%): " cpu
cpu=${cpu%.*}   # drop decimals
if ! [[ "$cpu" =~ ^[0-9]+$ ]]; then echo "Invalid number"; exit 1; fi
if [ "$cpu" -lt 70 ]; then echo "NORMAL"
elif [ "$cpu" -le 85 ]; then echo "WARNING"
else echo "CRITICAL"
fi
