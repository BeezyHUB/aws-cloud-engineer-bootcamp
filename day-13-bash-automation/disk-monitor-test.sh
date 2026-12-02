#!/bin/bash

read -r -p "Enter simulated disk usage: " DISK_USAGE

if [[ ! "$DISK_USAGE" =~ ^([0-9]|[1-9][0-9]|100)$ ]]; then
    echo "ERROR: Enter a whole number between 0 and 100."
    exit 1
fi

echo "Simulated Disk Usage: $DISK_USAGE%"

if [ "$DISK_USAGE" -ge 90 ]; then
    echo "CRITICAL: Disk space is almost full."

elif [ "$DISK_USAGE" -ge 80 ]; then
    echo "WARNING: Disk usage is high."

else
    echo "HEALTHY: Disk usage is normal."

fi
