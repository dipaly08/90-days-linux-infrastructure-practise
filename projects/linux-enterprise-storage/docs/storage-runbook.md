Enterprise RHEL Server Storage Administration – Practical Runbook
1. Project Background
This project documents a practical enterprise Linux storage administration exercise involving an RHEL 7.9 server with a hardware RAID controller.
The objective was to inspect the existing storage architecture, identify additional physical disks, inspect RAID virtual drives and LVM metadata, and plan storage allocation for separate data and backup mount points.
All organization-specific and confidential infrastructure details have been anonymized.
2. Host and Hardware Summary
ComponentGeneralized DetailsOperating SystemRed Hat Enterprise Linux 7.9KernelLinux 3.10 seriesRAID ControllerBroadcom / LSI MegaRAID SAS-3 familyController ManagementMegaRAID CLIOS StorageExisting RAID virtual driveAdditional Disk AApproximately 7 TB SAS SSDAdditional Disk BApproximately 3.5 TB SAS SSDFilesystemXFSPartition TableGPTStorage ManagementLinux block devices and LVM inspection
Storage layout
Device roleLinux device (example)Intended purposeOperating system/dev/sdaOS and existing LVMAdditional disk A/dev/sdcData storageAdditional disk B/dev/sddBackup storage
Device names are examples from the practical exercise, not permanent identifiers.
3. Storage Architecture
Physical Disks | Hardware RAID Controller | RAID Virtual Drives | Linux Block Devices | Partition Table | Filesystem or LVM | Mount Points
Important: A hardware RAID virtual drive is presented to Linux as a block device. RAID and LVM perform different functions.
4. Initial Storage Inspection
Commands used:
cat /proc/partitions
lsblk
lsblk -f
df -h
lspci | grep -i -E "raid|sas|scsi|megaraid"
blkid
pvs
vgs
lvs
Purpose:
Identify available block devices.
Inspect disk and partition sizes.
Check mounted filesystems.
Identify RAID controller hardware.
Inspect existing filesystem signatures.
Check existing LVM physical volumes, volume groups and logical volumes.
5. RAID Controller Inspection
The server used a Broadcom / LSI MegaRAID controller.
MegaRAID CLI installation
The appropriate vendor CLI package must be obtained from an authorized vendor source and verified before installation.
Example:
rpm -ivh <verified-package-name>.rpm
Example CLI symlink, after verifying the actual installation path:
ln -s <verified-cli-path> /usr/local/bin/perccli64
Controller inspection
perccli64 show
perccli64 /c0/vall show
perccli64 /c0/eall/sall show
These commands help inspect:
Controller status
Virtual drive status
Enclosure and physical disk status
Disk state and capacity
StorCLI note
StorCLI is another MegaRAID management utility. It is not necessarily installed by default. Use the vendor-supported package appropriate for the controller and OS.
No new RAID virtual drive should be created simply because Linux already detects the disks. Existing virtual-drive configuration must be checked first.
6. Existing LVM Metadata Inspection
The practical inspection identified existing LVM-related metadata on an additional storage device.
Commands:
pvs
vgs
lvs
pvdisplay
vgdisplay
lvdisplay
Additional checks:
lsblk -f
blkid
findmnt
swapon --show
Important lesson:
An apparently unused disk may still contain valuable partitions, LVM metadata, swap signatures or mounted filesystems.
Never assume that a detected disk is safe to format.
7. Storage Preparation – Planning Stage
Before preparing a disk for a new filesystem:
Verify its physical identity and serial number.
Confirm the RAID virtual drive mapping.
Check all partitions and filesystem signatures.
Inspect PV, VG and LV relationships.
Check active mount points and swap.
Identify processes using the device.
Confirm backup and recovery arrangements.
Obtain change approval.
Useful inspection commands:
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT,MODEL,SERIAL
findmnt
swapon --show
lsof
pvs
vgs
lvs -a -o +devices
8. GPT Partitioning
For a verified, approved, empty disk in a lab environment:
parted -s /dev/VERIFIED_DISK mklabel gpt
parted -s /dev/VERIFIED_DISK mkpart primary 0% 100%
partprobe /dev/VERIFIED_DISK
lsblk
Replace the placeholder only after verifying the disk.
Warning: Creating a new GPT partition table destroys the existing partition layout.
9. XFS Filesystem Creation
For an approved new partition with no required data:
mkfs.xfs /dev/VERIFIED_PARTITION
Check filesystem UUID:
blkid /dev/VERIFIED_PARTITION
Warning: Formatting destroys existing filesystem data.
10. Mount Point Configuration
Create mount points:
mkdir -p /data
mkdir -p /os_backup
Inspect UUID:
blkid
Back up the existing fstab:
cp -p /etc/fstab /etc/fstab.bak
Example persistent entries:
UUID=<DATA_FILESYSTEM_UUID> /data xfs defaults,nofail 0 0
UUID=<BACKUP_FILESYSTEM_UUID> /os_backup xfs defaults,nofail 0 0
Use actual UUID values. Never copy placeholder UUIDs.
Validate:
findmnt --verify
systemctl daemon-reload
mount -a
df -hT
findmnt /data
findmnt /os_backup
11. RAID vs LVM
FeatureRAIDLVMMain purposeRedundancy and performanceFlexible storage managementDisk poolingRAID arrayVolume groupMirroringRAID 1 and RAID 10No inherent protectionParityRAID 5 and RAID 6NoLogical volumesNot its primary purposeYesExtend root filesystemDepends on array capacityPossible using free VG spaceSnapshotsPlatform dependentSupportedBackup replacementNoNo
LVM Architecture
Physical Volume (PV) | Volume Group (VG) | Logical Volume (LV) | Filesystem | Mount Point
12. Root Filesystem Expansion – LVM
Inspect the current root filesystem:
df -hT /
lsblk -f
pvs
vgs
lvs -a -o lv_name,vg_name,lv_size,devices
If the volume group has free space, an existing logical volume may be extended.
Example only:
lvextend -r -L +5G /dev/VG_NAME/LV_NAME
Verify:
df -hT /
lvs
Always verify the actual VG, LV, filesystem type and free space first.
13. LVM Extension Using Additional Storage
For an approved, verified new disk:
pvcreate /dev/VERIFIED_PARTITION
vgextend VG_NAME /dev/VERIFIED_PARTITION
vgs
Then extend the appropriate LV and filesystem.
Do not run pvcreate on a disk containing existing data or required LVM metadata.
14. Verification and Troubleshooting
IssueUseful checksDisk not detectedlsblk, dmesgRAID virtual drive issueperccli64Existing disk signaturewipefs -n, blkidVG free spacevgsLV sizelvsMount failurefindmnt, journalctlFilesystem size mismatchdf -hT, xfs_infofstab problemfindmnt --verify
15. Production Safety
Maintain a verified independent backup.
Never identify disks by size alone.
Check serial numbers and controller mapping.
Never blindly run wipefs, mkfs or parted.
Do not deactivate a VG before checking its dependencies.
Do not disable swap without confirming its role.
Use a change window for production storage changes.
Keep a recovery and rollback plan.
Validate fstab before reboot.
Monitor filesystem and storage health after changes.
16. Practical Learning Outcomes
This exercise developed understanding of:
Enterprise RAID controller architecture.
Hardware RAID and virtual drive inspection.
Linux block-device identification.
LVM metadata inspection.
GPT partitioning concepts.
XFS filesystem administration.
UUID-based persistent mounting.
Storage troubleshooting.
Production change safety.
Linux storage documentation.
17. Important Interview Questions
What is the difference between RAID and LVM?
What is a RAID virtual drive?
What is the purpose of a MegaRAID controller?
What are PV, VG and LV?
How do you inspect an existing LVM configuration?
How do you extend a root filesystem?
Why is UUID preferred over device names in fstab?
What is the difference between XFS and EXT4?
What is the purpose of GPT?
Why must disk signatures be checked before formatting?
Can RAID replace backup?
What is the purpose of perccli64?
Project status: Documentation and practical storage inspection.
Destructive operations must be separately verified against actual execution records before being described as completed.

