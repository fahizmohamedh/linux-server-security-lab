#!/bin/bash

LOG_FILE="/var/log/auth.log"

echo "================================="
echo " Linux Authentication Monitor"
echo "================================="

if [ ! -r "$LOG_FILE" ]; then
    echo "ERROR: Cannot read authentication log."
    exit 1
fi

FAILED_LOGS=$(grep -a -i 'Failed password' "$LOG_FILE" \
    | grep -v 'COMMAND=/usr/bin/grep' || true)

FAILED_COUNT=$(printf '%s\n' "$FAILED_LOGS" | awk 'NF {count++} END {print count+0}')

echo ""
echo "Failed SSH Password Attempts: $FAILED_COUNT"

echo ""
echo "Failed Attempts by Source IP:"
echo "---------------------------------"

printf '%s\n' "$FAILED_LOGS" | awk '
/Failed password/ {
    for (i=1; i<NF; i++) {
        if ($i == "from") {
            print $(i+1)
            break
        }
    }
}' | sort | uniq -c | sort -nr

echo "---------------------------------"
echo "Monitoring completed"
echo "================================="
