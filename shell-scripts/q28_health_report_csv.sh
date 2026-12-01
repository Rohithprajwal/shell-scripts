#!/bin/bash
# Q28: Server health report in CSV
OUT=${1:-health_report.csv}
ts=$(date '+%Y-%m-%d %H:%M:%S')
host=$(hostname)
ip=$(hostname -I | awk '{print $1}')
up=$(uptime -p)
cpu=$(top -bn1 | awk '/Cpu\(s\)/ {print int(100 - $8)}')
mem=$(free | awk '/^Mem:/ {printf "%d", $3/$2*100}')
disk=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')
[ -f "$OUT" ] || echo "timestamp,hostname,ip,uptime,cpu_pct,mem_pct,disk_pct" > "$OUT"
echo "$ts,$host,$ip,\"$up\",$cpu,$mem,$disk" >> "$OUT"
echo "Saved to $OUT"; tail -1 "$OUT"
