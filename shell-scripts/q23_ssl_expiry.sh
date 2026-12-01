#!/bin/bash
# Q23: SSL certificate expiry monitoring
DOMAIN=${1:?Usage: $0 <domain>}
expiry=$(echo | openssl s_client -servername "$DOMAIN" -connect "$DOMAIN:443" 2>/dev/null \
         | openssl x509 -noout -enddate 2>/dev/null | cut -d= -f2)
[ -z "$expiry" ] && { echo "Could not retrieve certificate for $DOMAIN"; exit 1; }
days=$(( ( $(date -d "$expiry" +%s) - $(date +%s) ) / 86400 ))
echo "Domain   : $DOMAIN"
echo "Expires  : $expiry"
echo "Days left: $days"
[ "$days" -lt 30 ] && echo "WARNING: certificate expires within 30 days!"
