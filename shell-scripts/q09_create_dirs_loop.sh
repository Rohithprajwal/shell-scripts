#!/bin/bash
# Q9: Create multiple directories with a for loop
for d in development testing staging production; do
    mkdir -p "$d"
done
ok=1
for d in development testing staging production; do
    if [ -d "$d" ]; then echo "OK: $d created"; else echo "FAILED: $d"; ok=0; fi
done
[ $ok -eq 1 ] && echo "All directories created successfully."
