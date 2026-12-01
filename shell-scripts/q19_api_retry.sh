#!/bin/bash
# Q19: API retry automation
URL=${1:-https://example.com}
MAX=5
DELAY=3
for ((i=1; i<=MAX; i++)); do
    code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")
    echo "Attempt $i: HTTP $code"
    if [[ "$code" =~ ^2 ]]; then
        echo "Success!"
        exit 0
    fi
    # retry on connection failure (000) or temporary errors (429, 5xx)
    if [ "$code" = "000" ] || [ "$code" = "429" ] || [[ "$code" =~ ^5 ]]; then
        [ $i -lt $MAX ] && { echo "Retrying in ${DELAY}s..."; sleep $DELAY; }
    else
        echo "Non-retryable status $code. Stopping."
        exit 1
    fi
done
echo "Failed after $MAX attempts."
exit 1
