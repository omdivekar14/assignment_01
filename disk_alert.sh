#!/bin/bash

# Configuration
THRESHOLD=80
EMAIL="omdivekar19@gmail.com"
PARTITION="/"

# Get current disk usage %
USAGE=$(df -h "$PARTITION" | awk 'NR==2 {gsub(/%/,""); print $5}')

# Check if usage exceeds threshold
if [ "$USAGE" -ge "$THRESHOLD" ]; then
    MESSAGE="⚠️ Disk usage on $(hostname) is at ${USAGE}% for partition ${PARTITION} as of $(date)"
    echo "$MESSAGE" | mail -s "Disk Space Alert on $(hostname)" "$EMAIL"
fi
