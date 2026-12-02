#!/bin/bash

echo "=============================="
echo "FILESYSTEM MONITORING REPORT"
echo "=============================="

for FILESYSTEM in / /mnt/c /tmp
do
    echo "Checking: $FILESYSTEM"

    DISK_USAGE=$(df -P "$FILESYSTEM" | awk 'NR==2 {print $5}' | tr -d '%')

    echo "Disk Usage: $DISK_USAGE%"

    if [ "$DISK_USAGE" -ge 90 ]; then
        echo "Status: CRITICAL"
    elif [ "$DISK_USAGE" -ge 80 ]; then
        echo "Status: WARNING"
    else
        echo "Status: HEALTHY"
    fi

    echo "------------------------------"
done

echo "All checks completed."
