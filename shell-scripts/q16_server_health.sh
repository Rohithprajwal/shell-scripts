#!/bin/bash
# Q16: Complete server health monitoring
CPU_WARN=${CPU_WARN:-70};  CPU_CRIT=${CPU_CRIT:-90}
MEM_WARN=${MEM_WARN:-70};  MEM_CRIT=${MEM_CRIT:-90}
DISK_WARN=${DISK_WARN:-70}; DISK_CRIT=${DISK_CRIT:-90}

cpu=$(top -bn1 | awk '/Cpu\(s\)/ {print int(100 - $8)}')
mem=$(free | awk '/^Mem:/ {printf "%d", $3/$2*100}')
disk=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "CPU: ${cpu}%  Memory: ${mem}%  Disk(/): ${disk}%"

status="HEALTHY"
if [ "$cpu" -ge "$CPU_CRIT" ] || [ "$mem" -ge "$MEM_CRIT" ] || [ "$disk" -ge "$DISK_CRIT" ]; then
    status="CRITICAL"
elif [ "$cpu" -ge "$CPU_WARN" ] || [ "$mem" -ge "$MEM_WARN" ] || [ "$disk" -ge "$DISK_WARN" ]; then
    status="WARNING"
fi
echo "Overall status: $status"
