#!/bin/bash

echo "=============================="
echo "    SYSTEM HEALTH REPORT"
echo "=============================="

echo "Date and Time:"
date

echo "System Uptime:"
uptime

echo "Memory Usage:"
free -h

echo "Disk Usage:"
df -h

echo "=============================="
echo "System check completed."
echo "=============================="
