#!/bin/bash
# Q26: Interactive service management menu
APPROVED_SERVICES=(nginx cron)       # approved test services
[[ "$EUID" -eq 0 ]] || echo "Note: run with sudo for start/stop/restart."

read -p "Service name: " svc
ok=0
for s in "${APPROVED_SERVICES[@]}"; do [ "$s" = "$svc" ] && ok=1; done
[ $ok -eq 1 ] || { echo "Service '$svc' is not approved."; exit 1; }

while true; do
    echo
    echo "1) Check  2) Start  3) Stop  4) Restart  5) Exit"
    read -p "Choice: " ch
    case $ch in
        1) systemctl status "$svc" --no-pager | head -5 ;;
        2) systemctl start "$svc"   && echo "Started"   || echo "Failed" ;;
        3) systemctl stop "$svc"    && echo "Stopped"   || echo "Failed" ;;
        4) systemctl restart "$svc" && echo "Restarted" || echo "Failed" ;;
        5) echo "Bye"; break ;;
        *) echo "Invalid choice" ;;
    esac
done
