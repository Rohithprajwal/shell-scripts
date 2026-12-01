#!/bin/bash
# Q17: SSH connectivity checker
# Usage: ./q17_ssh_connectivity.sh servers.txt
FILE=${1:-servers.txt}
[ -f "$FILE" ] || { echo "File $FILE not found"; exit 1; }
: > reachable.txt; : > unreachable.txt

while read -r host; do
    [ -z "$host" ] && continue
    if ssh -o BatchMode=yes -o ConnectTimeout=5 -o StrictHostKeyChecking=no "$host" exit &>/dev/null; then
        echo "$host" >> reachable.txt
        echo "[OK]   $host"
    else
        echo "$host" >> unreachable.txt
        echo "[FAIL] $host"
    fi
done < "$FILE"
echo "Reachable: $(wc -l < reachable.txt)  Unreachable: $(wc -l < unreachable.txt)"
