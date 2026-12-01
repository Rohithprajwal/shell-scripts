#!/bin/bash
# Q11: break and continue
for n in {1..30}; do
    [ $((n % 3)) -eq 0 ] && continue
    [ "$n" -eq 25 ] && { echo "Reached 25, stopping."; break; }
    echo "$n"
done
