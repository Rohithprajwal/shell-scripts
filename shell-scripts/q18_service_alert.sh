#!/bin/bash
# Q18: Service monitoring and alerting
# Usage: NOTIFY_METHOD=mail ADMIN_EMAIL=admin@example.com ./q18_service_alert.sh nginx
# NOTIFY_METHOD: echo (default) | mail | webhook
SERVICE=${1:?Usage: $0 <service>}
LOG_FILE=${LOG_FILE:-incidents.log}
NOTIFY_METHOD=${NOTIFY_METHOD:-echo}
ADMIN_EMAIL=${ADMIN_EMAIL:-admin@example.com}
WEBHOOK_URL=${WEBHOOK_URL:-}

notify() {
    case "$NOTIFY_METHOD" in
        mail)    echo "$1" | mail -s "ALERT: $SERVICE down" "$ADMIN_EMAIL" ;;
        webhook) curl -s -X POST -H 'Content-Type: application/json' \
                      -d "{\"text\":\"$1\"}" "$WEBHOOK_URL" >/dev/null ;;
        *)       echo "$1" ;;
    esac
}

if systemctl is-active --quiet "$SERVICE"; then
    echo "$SERVICE is running."
else
    msg="$(date '+%F %T') ALERT: service $SERVICE is INACTIVE on $(hostname)"
    echo "$msg" >> "$LOG_FILE"
    notify "$msg"
fi
