#!/bin/bash
# Q29: Website availability monitoring
# Usage: ./q29_website_monitor.sh urls.txt
FILE=${1:-urls.txt}
SLOW=${SLOW:-2}   # seconds
while read -r url; do
    [ -z "$url" ] && continue
    read code t <<< $(curl -s -o /dev/null -w "%{http_code} %{time_total}" --max-time 10 "$url")
    if [ "$code" = "000" ] || [ "$code" -ge 400 ]; then
        echo "[DOWN] $url (HTTP $code)"
    elif (( $(echo "$t > $SLOW" | bc -l) )); then
        echo "[SLOW] $url (HTTP $code, ${t}s)"
    else
        echo "[UP]   $url (HTTP $code, ${t}s)"
    fi
done < "$FILE"
