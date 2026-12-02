#!/bin/bash

PROJECT="AWS Cloud Bootcamp"
DAY=13
HOSTNAME=$(hostname)
CURRENT_DATE=$(date)
DISK_THRESHOLD=80

echo "Project: $PROJECT"
echo "Training Day: $DAY"
echo "Server Name: $HOSTNAME"
echo "Current Date: $CURRENT_DATE"
echo "Disk Warning Threshold: $DISK_THRESHOLD%"
