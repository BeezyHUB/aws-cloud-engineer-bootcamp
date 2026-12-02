#!/bin/bash

COUNT=1

echo "=============================="
echo "AUTOMATED MEMORY MONITOR"
echo "=============================="

while [ "$COUNT" -le 5 ]
do
    echo "Health Check #$COUNT"
    date

    free -h

    echo "------------------------------"

    COUNT=$((COUNT + 1))

    if [ "$COUNT" -le 5 ]; then
        sleep 5
    fi
done

echo "Monitoring completed."
