#!/bin/bash
# Q14: Environment variable validation
# Usage: APP_ENV=dev APP_PORT=8080 ./q14_env_validation.sh
case "$APP_ENV" in
    dev|qa|prod) ;;
    *) echo "ERROR: APP_ENV must be dev, qa, or prod (got '${APP_ENV}')"; exit 1 ;;
esac
APP_PORT=${APP_PORT:-8080}
echo "APP_ENV  = $APP_ENV"
echo "APP_PORT = $APP_PORT"
