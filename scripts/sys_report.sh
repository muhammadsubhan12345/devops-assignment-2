#!/bin/bash
HOST=$(hostname)
TODAY=$(date +%Y-%m-%d)
echo "Hostname: $HOST"
echo "Date: $TODAY"
echo "User: $(whoami)"
echo "Disk usage of /:"
df -h /
