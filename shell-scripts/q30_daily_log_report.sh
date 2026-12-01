#!/bin/bash
# Q30: Daily log report for the previous day
# Log format: 2026-01-01 10:00:00 [ERROR] message
# Schedule (daily at 6 AM):  crontab -e  ->
#   0 6 * * * /path/to/q30_daily_log_report.sh /var/log/app.log >> /var/log/daily_report.out 2>&1
LOG=${1:-app.log}
YDAY=$(date -d yesterday +%Y-%m-%d)
REPORT="daily_report_${YDAY}.txt"
errors=$(grep "^$YDAY" "$LOG" | grep -c '\[ERROR\]')
warns=$(grep "^$YDAY" "$LOG" | grep -c '\[WARNING\]')
{
  echo "Daily Log Summary for $YDAY"
  echo "Errors  : $errors"
  echo "Warnings: $warns"
} > "$REPORT"
cat "$REPORT"
