#!/bin/bash

check_cpu() {
    echo "CPU LOAD AND UPTIME"
    uptime
    echo "------------------------------"
}

check_memory() {
    echo "MEMORY USAGE"
    free -h
    echo "------------------------------"
}

check_disk() {
    echo "DISK USAGE"
    df -h /
    echo "------------------------------"
}

echo "=============================="
echo "SYSTEM HEALTH REPORT"
echo "=============================="

check_cpu
check_memory
check_disk

echo "All health checks completed."
