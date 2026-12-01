#!/bin/bash
# Q31: Multi-server health monitoring over SSH
# Usage: ./q31_multi_server_health.sh servers.txt
FILE=${1:-servers.txt}
REPORT="consolidated_health_$(date +%Y%m%d_%H%M%S).txt"
SSH_OPTS="-o BatchMode=yes -o ConnectTimeout=5 -o StrictHostKeyChecking=no"
REMOTE_CMD='echo "CPU: $(top -bn1 | awk "/Cpu\(s\)/ {print int(100-\$8)}")%"
echo "MEM: $(free | awk "/^Mem:/ {printf \"%d\", \$3/\$2*100}")%"
echo "DISK: $(df -P / | awk "NR==2 {print \$5}")"
echo "UP: $(uptime -p)"'

echo "Health report - $(date)" > "$REPORT"
while read -r host; do
    [ -z "$host" ] && continue
    echo "--- $host ---" >> "$REPORT"
    if out=$(timeout 20 ssh $SSH_OPTS "$host" "$REMOTE_CMD" 2>&1); then
        echo "$out" >> "$REPORT"
    else
        echo "FAILED: connection error or timeout" >> "$REPORT"
    fi
done < "$FILE"
cat "$REPORT"
