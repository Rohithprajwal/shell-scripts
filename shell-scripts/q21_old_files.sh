#!/bin/bash
# Q21: Find files older than 7 days (report only, nothing is deleted)
DIR=${1:-.}
REPORT="old_files_report.txt"
[ -d "$DIR" ] || { echo "Directory not found"; exit 1; }
{
  echo "Files older than 7 days in $DIR - $(date)"
  printf "%-50s %10s  %s\n" NAME SIZE MODIFIED
  find "$DIR" -type f -mtime +7 -printf "%-50p %10s  %TY-%Tm-%Td %TH:%TM\n"
} | tee "$REPORT"
echo "Report saved to $REPORT"
