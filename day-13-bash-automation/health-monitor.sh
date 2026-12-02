#!/bin/bash

set -o pipefail

WARNING=80
CRITICAL=90

evaluate_usage() {
    local USAGE="$1"

    if [[ ! "$USAGE" =~ ^[0-9]+$ ]]; then
        echo "UNKNOWN: Unable to collect usage."
        return 1
    elif [ "$USAGE" -ge "$CRITICAL" ]; then
        echo "Status: CRITICAL"
    elif [ "$USAGE" -ge "$WARNING" ]; then
        echo "Status: WARNING"
    else
        echo "Status: HEALTHY"
    fi
}

check_cpu() {
    echo "SYSTEM LOAD AND UPTIME"
    uptime
    echo "------------------------------"
}

check_memory() {
    echo "MEMORY MONITORING"

    local MEMORY_USAGE

    MEMORY_USAGE=$(free | awk '/^Mem:/ {printf "%.0f", ($2-$7)/$2*100}')

    free -h
    echo "Estimated Memory Usage: $MEMORY_USAGE%"
    evaluate_usage "$MEMORY_USAGE"

    echo "------------------------------"
}

check_disk() {
    echo "DISK MONITORING"

    local FILESYSTEM
    local DISK_USAGE

    for FILESYSTEM in / /mnt/c /tmp
    do
        echo "Filesystem path: $FILESYSTEM"

        if DISK_USAGE=$(df -P "$FILESYSTEM" | awk 'NR==2 {print $5}' | tr -d '%'); then
            echo "Disk Usage: $DISK_USAGE%"
            evaluate_usage "$DISK_USAGE"
        else
            echo "Status: UNKNOWN"
        fi

        echo "------------------------------"
    done
}

echo "=============================="
echo "AUTOMATED SYSTEM HEALTH REPORT"
echo "=============================="

echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "Warning Threshold: $WARNING%"
echo "Critical Threshold: $CRITICAL%"
echo "------------------------------"

check_cpu
check_memory
check_disk

echo "System health report completed."
