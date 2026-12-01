#!/bin/bash
# Q7: Process status checker
read -p "Enter process name: " name
pids=$(pgrep -x "$name")
if [ -n "$pids" ]; then
    echo "Process '$name' is running. PID(s): $pids"
else
    echo "PROCESS NOT RUNNING"
fi
