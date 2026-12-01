#!/bin/bash
# Q22: Automated directory backup
# Usage: ./q22_backup.sh /source/dir /backup/dir
SRC=${1:?Usage: $0 <source> <destination>}
DEST=${2:?Usage: $0 <source> <destination>}
[ -d "$SRC" ] || { echo "Source directory not found"; exit 1; }
mkdir -p "$DEST"
ARCHIVE="$DEST/backup_$(basename "$SRC")_$(date +%Y%m%d_%H%M%S).tar.gz"

tar -czf "$ARCHIVE" -C "$(dirname "$SRC")" "$(basename "$SRC")" || { echo "Backup failed"; exit 1; }
if [ -s "$ARCHIVE" ] && tar -tzf "$ARCHIVE" &>/dev/null; then
    echo "Backup OK and readable: $ARCHIVE ($(du -h "$ARCHIVE" | cut -f1))"
else
    echo "Archive verification FAILED"; exit 1
fi
