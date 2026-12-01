#!/bin/bash
# Q6: Disk usage monitoring (threshold 80%)
THRESHOLD=80
found=0
while read -r usage mount; do
    pct=${usage%\%}
    if [ "$pct" -gt "$THRESHOLD" ]; then
        echo "WARNING: $mount is at ${pct}% usage"
        found=1
    fi
done < <(df -hP -x tmpfs -x devtmpfs | awk 'NR>1 {print $5, $6}')
[ $found -eq 0 ] && echo "All filesystems are below ${THRESHOLD}%."
