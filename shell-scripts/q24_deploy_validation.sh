#!/bin/bash
# Q24: Deployment configuration validation
REQUIRED_VARS=(APP_ENV APP_HOME DB_HOST)
CONFIG_FILES=(/etc/hosts)            # change to your real config files
PORTS=(8080)                         # ports that must be free
DEPLOY_DIR=${DEPLOY_DIR:-/tmp}

fail=0
for v in "${REQUIRED_VARS[@]}"; do
    [ -n "${!v}" ] && echo "[OK] env $v set" || { echo "[FAIL] env $v missing"; fail=1; }
done
for f in "${CONFIG_FILES[@]}"; do
    [ -r "$f" ] && echo "[OK] config $f" || { echo "[FAIL] config $f missing/unreadable"; fail=1; }
done
for p in "${PORTS[@]}"; do
    if ss -ltn | grep -q ":$p "; then echo "[FAIL] port $p already in use"; fail=1
    else echo "[OK] port $p free"; fi
done
[ -w "$DEPLOY_DIR" ] && echo "[OK] $DEPLOY_DIR writable" || { echo "[FAIL] $DEPLOY_DIR not writable"; fail=1; }

if [ $fail -ne 0 ]; then echo "Validation FAILED. Deployment stopped."; exit 1; fi
echo "All validations passed. Proceeding with deployment..."
