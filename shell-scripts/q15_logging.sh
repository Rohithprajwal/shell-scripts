#!/bin/bash
# Q15: Timestamped logging
LOG_FILE="app.log"
log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') [$1] $2" >> "$LOG_FILE"
}
: > "$LOG_FILE"
log INFO    "Application started"
log INFO    "Configuration loaded"
log WARNING "Disk usage is high"
log ERROR   "Database connection failed"
log INFO    "Application stopped"
cat "$LOG_FILE"
