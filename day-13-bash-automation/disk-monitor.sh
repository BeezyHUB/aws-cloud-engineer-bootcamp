#!/bin/bash

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo "=============================="
echo "DISK MONITORING REPORT"
echo "=============================="

echo "Current Disk Usage: $DISK_USAGE%"

if [ "$DISK_USAGE" -ge 90 ]; then
    echo "CRITICAL: Disk space is almost full."

elif [ "$DISK_USAGE" -ge 80 ]; then
    echo "WARNING: Disk usage is high."

else
    echo "HEALTHY: Disk usage is normal."

fi
