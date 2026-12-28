#!/bin/bash
Enterprise Linux Storage Verification
Purpose: Read-only storage health and configuration inspection.
Supported: RHEL 7/8/9 and compatible distributions.
set -u
section() {
echo
echo "=========================================="
echo "$1"
echo "=========================================="
}
section "HOST INFORMATION"
hostname
date
uname -r
cat /etc/redhat-release 2>/dev/null || true
section "BLOCK DEVICES"
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT 2>/dev/null || lsblk
section "FILESYSTEM CAPACITY"
df -hT
section "INODE CAPACITY"
df -ih
section "BLOCK DEVICE UUIDS"
blkid 2>/dev/null || true
section "LVM PHYSICAL VOLUMES"
pvs 2>/dev/null || echo "LVM PV information unavailable"
section "LVM VOLUME GROUPS"
vgs 2>/dev/null || echo "LVM VG information unavailable"
section "LVM LOGICAL VOLUMES"
lvs 2>/dev/null || echo "LVM LV information unavailable"
section "MOUNT INFORMATION"
findmnt 2>/dev/null || mount
section "SWAP INFORMATION"
swapon --show 2>/dev/null || cat /proc/swaps
section "SOFTWARE RAID STATUS"
if [ -r /proc/mdstat ]; then
cat /proc/mdstat
else
echo "Software RAID status unavailable"
fi
section "RECENT STORAGE-RELATED KERNEL MESSAGES"
dmesg 2>/dev/null | grep -iE 'I/O error|blk_update|scsi|ata|nvme|raid|xfs|ext4' | tail -30 || true
section "VERIFICATION COMPLETED"
echo "Inspection only. No storage configuration was changed."





