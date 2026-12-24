#!/bin/bash
 
# Enterprise RHEL Server Health Check
# Read-only validation script
 
REPORT_DATE=$(date '+%Y-%m-%d %H:%M:%S')
 
echo "========================================"
echo " ENTERPRISE LINUX SERVER HEALTH CHECK"
echo "========================================"
echo "Date: $REPORT_DATE"
 
echo
echo "===== OPERATING SYSTEM ====="
cat /etc/redhat-release
uname -r
hostnamectl
 
echo
echo "===== CPU AND MEMORY ====="
lscpu | grep -E 'Model name|Socket|Core|Thread'
free -h
 
echo
echo "===== STORAGE ====="
lsblk -f
df -hT
pvs 2>/dev/null
vgs 2>/dev/null
lvs 2>/dev/null
 
echo
echo "===== NETWORK ====="
ip -br address
ip route
 
echo
echo "===== SECURITY ====="
getenforce
systemctl is-active firewalld
systemctl is-active sshd
 
echo
echo "===== TIME SYNCHRONIZATION ====="
timedatectl
systemctl is-active chronyd
 
echo
echo "===== FAILED SERVICES ====="
systemctl --failed
 
echo
echo "===== SYSTEM ERRORS ====="
journalctl -b -p err --no-pager -n 20
 
echo
echo "========================================"
echo "HEALTH CHECK FINISHED"
echo "========================================"
