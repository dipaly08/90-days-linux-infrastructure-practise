#!/bin/bash
 
echo "=================================="
echo " Linux Storage Inspection Report"
echo "=================================="
 
echo
echo "1. Host Information"
hostname
cat /etc/redhat-release
uname -r
 
echo
echo "2. Block Devices"
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT,MODEL
 
echo
echo "3. Filesystem Usage"
df -hT
 
echo
echo "4. Physical Volumes"
pvs
 
echo
echo "5. Volume Groups"
vgs
 
echo
echo "6. Logical Volumes"
lvs -a -o lv_name,vg_name,lv_size,devices
 
echo
echo "7. Mounted Filesystems"
findmnt
 
echo
echo "8. Swap Information"
swapon --show
 
echo
echo "9. RAID Controller Hardware"
lspci | grep -i -E "raid|sas|scsi|megaraid" || true
 
echo
echo "=================================="
echo " Inspection Completed"
echo " No storage changes were made."
echo "=================================="
