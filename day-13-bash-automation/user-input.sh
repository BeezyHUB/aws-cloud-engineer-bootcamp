#!/bin/bash

read -r -p "Enter your server name: " SERVER_NAME
read -r -p "Enter disk warning threshold: " THRESHOLD

echo "=============================="
echo "MONITORING CONFIGURATION"
echo "=============================="

echo "Server: $SERVER_NAME"
echo "Disk Warning Threshold: $THRESHOLD%"
