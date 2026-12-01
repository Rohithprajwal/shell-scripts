#!/bin/bash
# Q20: Log analysis
# Expected log format (same as Q15): 2026-01-01 10:00:00 [ERROR] message
LOG=${1:-app.log}
[ -f "$LOG" ] || { echo "Log file not found"; exit 1; }
echo "ERROR   : $(grep -c '\[ERROR\]'   "$LOG")"
echo "WARNING : $(grep -c '\[WARNING\]' "$LOG")"
echo "INFO    : $(grep -c '\[INFO\]'    "$LOG")"
echo
echo "Top 5 error messages:"
sed -n 's/.*\[ERROR\] //p' "$LOG" | sort | uniq -c | sort -rn | head -5
