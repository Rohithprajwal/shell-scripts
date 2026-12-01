#!/bin/bash
# Q5: Memory utilization checker
read total used avail <<< $(free -m | awk '/^Mem:/ {print $2, $3, $7}')
pct=$(( used * 100 / total ))
echo "Total    : ${total} MB"
echo "Used     : ${used} MB"
echo "Available: ${avail} MB"
echo "Usage    : ${pct}%"
[ "$pct" -gt 80 ] && echo "WARNING: Memory usage exceeds 80%" || echo "Memory usage OK"
