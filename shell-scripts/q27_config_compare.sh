#!/bin/bash
# Q27: Configuration file comparison
F1=${1:?Usage: $0 old.conf new.conf}
F2=${2:?Usage: $0 old.conf new.conf}
echo "=== Removed (only in $F1) ==="
comm -23 <(sort "$F1") <(sort "$F2")
echo "=== Added (only in $F2) ==="
comm -13 <(sort "$F1") <(sort "$F2")
echo "=== Modified (same key, different value; key=value files) ==="
join -t= <(sort -t= -k1,1 "$F1") <(sort -t= -k1,1 "$F2") | awk -F= '$2!=$3 {print $1": "$2" -> "$3}'
