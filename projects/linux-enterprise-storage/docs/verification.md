Linux Storage Verification Guide
1. Purpose
This document provides verification procedures for enterprise Linux storage environments involving hardware RAID, software RAID, LVM, partitions, XFS filesystems and persistent mount points.
The commands in this document are primarily for inspection and verification. They should be executed with appropriate privileges.
2. Physical Disk Verification
List available block devices:
lsblk
lsblk -f
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT,MODEL,SERIAL
Check disk partitions:
fdisk -l
cat /proc/partitions
Check filesystem signatures and UUIDs:
blkid
wipefs -n /dev/DEVICE
Check kernel storage messages:
dmesg -T | grep -iE 'disk|scsi|sas|error|fail'
Expected result:
Disks are detected.
Disk sizes and serial numbers are identifiable.
Existing filesystem and partition information is visible.
No unexplained I/O errors are present.
3. Hardware RAID Verification
For supported Broadcom / LSI MegaRAID controllers, use the vendor-supported CLI.
Check controller:
perccli64 show
Check virtual drives:
perccli64 /c0/vall show
Check physical drives:
perccli64 /c0/eall/sall show
Verify:
Controller health.
Virtual drive state.
Physical disk state.
RAID level.
Capacity.
Foreign or degraded configuration warnings.
Note: The exact commands and output depend on the installed MegaRAID CLI version and controller model.
4. Software RAID Verification
If Linux software RAID is used, check:
cat /proc/mdstat
mdadm --detail --scan
For an identified array:
mdadm --detail /dev/mdX
Verify:
RAID array state.
Active and working devices.
Failed devices.
Degraded status.
Recovery or rebuild progress.
Do not assemble, stop, create or rebuild arrays without confirming the array metadata, device identities and recovery plan.
5. LVM Verification
Check physical volumes:
pvs
pvdisplay
Check volume groups:
vgs
vgdisplay
Check logical volumes:
lvs
lvdisplay
Show logical volume backing devices:
lvs -a -o lv_name,vg_name,lv_size,devices
Verify:
PV membership.
VG size and available free space.
LV size and allocation.
Correct relationship between physical volumes, volume groups and logical volumes.
6. Filesystem Verification
Check filesystem types:
lsblk -f
blkid
df -hT
For XFS filesystems:
xfs_info /mountpoint
Verify:
Expected filesystem type.
Correct filesystem UUID.
Available capacity.
Filesystem mounted at the intended location.
Do not run filesystem repair commands on a mounted production filesystem without an approved recovery procedure.
7. Mount Point Verification
List mounted filesystems:
findmnt
Check individual mount points:
findmnt /
findmnt /data
findmnt /os_backup
Check persistent mount configuration:
cat /etc/fstab
findmnt --verify --verbose
Check filesystem capacity:
df -hT
df -i
Verify:
Mount point exists.
Correct source device or UUID is mounted.
Correct filesystem type is used.
Persistent mount configuration is valid.
8. Root Filesystem Verification
Inspect root filesystem:
df -hT /
lsblk -f
pvs
vgs
lvs -a -o lv_name,vg_name,lv_size,devices
Compare:
Current root filesystem capacity.
Logical volume size.
Available VG space.
Underlying storage devices.
Never assume that free space exists just because a physical disk is detected.
9. Storage Error Verification
Check kernel messages:
dmesg -T | grep -iE 'I/O error|medium error|reset|timeout|failed'
Check system logs:
journalctl -k -p warning
journalctl -p err
Check disk and filesystem usage:
df -hT
df -i
Investigate:
I/O errors.
Device timeouts.
Filesystem capacity issues.
Inode exhaustion.
RAID degradation.
LVM allocation problems.
10. Final Verification Checklist
[ ] Physical disks identified by model, size and serial number.
[ ] RAID controller status checked, if applicable.
[ ] RAID virtual drive status checked, if applicable.
[ ] Software RAID state checked, if applicable.
[ ] PV, VG and LV relationships verified.
[ ] Filesystem type and UUID verified.
[ ] Mount points verified.
[ ] /etc/fstab validated.
[ ] Filesystem capacity checked.
[ ] Kernel and system logs reviewed.
[ ] Backup and recovery arrangements confirmed.
11. Safety Notes
Verification commands should be preferred before any storage modification.
Never identify a disk by capacity alone.
Do not run mkfs, pvcreate, wipefs or partition-table creation commands on an unverified device.
RAID redundancy is not a replacement for independent backup.
Do not initiate RAID rebuilds without verifying the failed disk, array state and recovery plan.
Perform production storage changes only with approval and a documented rollback plan.
12. Learning Outcome
This verification procedure develops practical skills in:
Enterprise RAID monitoring.
Linux block-device inspection.
Software RAID monitoring.
LVM administration.
XFS filesystem verification.
Persistent mount validation.
Linux storage troubleshooting.
Production storage safety.
