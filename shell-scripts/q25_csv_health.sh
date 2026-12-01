#!/bin/bash
# Q25: CSV-based server health analysis
# CSV format: hostname,cpu,memory,disk (with header)
CSV=${1:-servers.csv}
CPU_T=${CPU_T:-80}; MEM_T=${MEM_T:-80}; DISK_T=${DISK_T:-80}
[ -f "$CSV" ] || { echo "CSV not found"; exit 1; }
awk -F, -v c=$CPU_T -v m=$MEM_T -v d=$DISK_T '
NR==1 {print "UNHEALTHY SERVERS REPORT"; printf "%-15s %5s %5s %5s\n","HOST","CPU","MEM","DISK"; next}
$2>c || $3>m || $4>d {printf "%-15s %5s %5s %5s\n",$1,$2,$3,$4; n++}
END {print "Total unhealthy:", n+0}' "$CSV" | tee unhealthy_report.txt
