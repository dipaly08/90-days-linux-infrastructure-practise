#!/bin/bash
 
CPU_USAGE=75
 
if [ "$CPU_USAGE" -ge 90 ]; then
    echo "CRITICAL: CPU usage"
elif [ "$CPU_USAGE" -ge 70 ]; then
    echo "WARNING: CPU usage"
else
    echo "CPU usage is normal"
fi
