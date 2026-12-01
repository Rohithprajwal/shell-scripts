#!/bin/bash
# Q32: Log rotation and retention
# Usage: ./q32_log_rotation.sh [--dry-run]
LOG_DIR=${LOG_DIR:-/var/log/myapp}
ARCHIVE_DIR=${ARCHIVE_DIR:-$LOG_DIR/archive}
MIN_AGE_DAYS=${MIN_AGE_DAYS:-1}       # only rotate logs untouched for N days
RETENTION_DAYS=${RETENTION_DAYS:-30}
ERR_LOG=${ERR_LOG:-rotation_errors.log}
DRY=0; [ "$1" = "--dry-run" ] && DRY=1

err() { echo "$(date '+%F %T') ERROR: $1" | tee -a "$ERR_LOG"; }
run() { if [ $DRY -eq 1 ]; then echo "[DRY-RUN] $*"; else "$@"; fi; }

[ -d "$LOG_DIR" ] || { err "Log dir $LOG_DIR not found"; exit 1; }
run mkdir -p "$ARCHIVE_DIR"

for f in $(find "$LOG_DIR" -maxdepth 1 -name "*.log" -mtime +$MIN_AGE_DAYS); do
    # skip files currently open by a process (active)
    if command -v lsof >/dev/null && lsof "$f" &>/dev/null; then
        echo "Skipping active log: $f"; continue
    fi
    run gzip -c "$f" > /dev/null 2>&1 && \
    { run tar -czf "$ARCHIVE_DIR/$(basename "$f")_$(date +%Y%m%d).tar.gz" -C "$LOG_DIR" "$(basename "$f")" \
        && run rm -f "$f" || err "Failed to archive $f"; }
done

echo "Applying retention: deleting archives older than $RETENTION_DAYS days"
if [ $DRY -eq 1 ]; then
    find "$ARCHIVE_DIR" -name "*.tar.gz" -mtime +$RETENTION_DAYS -print | sed 's/^/[DRY-RUN] would delete /'
else
    find "$ARCHIVE_DIR" -name "*.tar.gz" -mtime +$RETENTION_DAYS -delete
fi
