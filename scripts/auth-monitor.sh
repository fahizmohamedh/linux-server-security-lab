
#!/bin/bash

LOG_FILE="/var/log/auth.log"

echo "================================="
echo " Linux Authentication Monitor"
echo "================================="

if [ ! -r "$LOG_FILE" ]; then
    echo "ERROR: Cannot read authentication log."
    exit 1
fi

FAILED_COUNT=$(grep -a -iE 'failed|failure|invalid user' "$LOG_FILE" \
    | grep -v 'COMMAND=/usr/bin/grep' \
    | wc -l)

echo "Failure-related log entries: $FAILED_COUNT"

echo "================================="
echo " Monitoring completed"
echo "================================="
