#!/bin/bash
 
# Enterprise Linux Server Information
 
HOSTNAME=$(hostname)
OS=$(cat /etc/os-release | grep '^PRETTY_NAME=' | cut -d= -f2- | tr -d '"')
KERNEL=$(uname -r)
UPTIME=$(uptime -p)
IP=$(hostname -I)
 
echo "=================================="
echo "       SERVER HEALTH SUMMARY"
echo "=================================="
 
echo "Hostname       : $HOSTNAME"
echo "Operating System: $OS"
echo "Kernel         : $KERNEL"
echo "Uptime         : $UPTIME"
echo "IP Address     : $IP"
 
echo "=================================="
echo "Report completed."
