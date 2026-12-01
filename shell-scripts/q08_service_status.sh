#!/bin/bash
# Q8: Service status checker using systemctl
read -p "Enter service name: " svc
if ! systemctl list-unit-files "${svc}.service" 2>/dev/null | grep -q "^${svc}.service"; then
    echo "Invalid service name: '$svc' not found."
    exit 1
fi
status=$(systemctl is-active "$svc")
echo "Service '$svc' status: $status"
[ "$status" = "active" ] && echo "Service is running." || echo "Service is NOT running."
