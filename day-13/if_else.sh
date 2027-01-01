#!/bin/bash
 
DISK_USAGE=85
 
if [ "$DISK_USAGE" -ge 80 ]; then
    echo "WARNING: Disk usage is high"
else
    echo "Disk usage is normal"
fi

