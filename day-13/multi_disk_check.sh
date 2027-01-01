#!/bin/bash
 
MOUNT_POINTS=("/" "/boot" "/var")
 
for MOUNT in "${MOUNT_POINTS[@]}"
do
    if findmnt -rn --mountpoint "$MOUNT" >/dev/null 2>&1; then
        USAGE=$(df -P "$MOUNT" | awk 'NR==2 {print $5}')
        echo "MOUNT: $MOUNT | USAGE: $USAGE"
    else
        echo "WARNING: $MOUNT is not mounted"
    fi
done
