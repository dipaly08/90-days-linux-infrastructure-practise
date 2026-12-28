Enterprise Linux Storage Architecture
1. Introduction
Enterprise Linux storage management involves identifying physical disks, configuring RAID, managing logical storage, creating filesystems and mounting storage for applications and system services.
This document explains the relationship between hardware RAID, software RAID, Linux block devices, LVM, filesystems and mount points.
The architecture is relevant to Red Hat Enterprise Linux environments.
2. Complete Enterprise Storage Architecture
Typical hardware RAID architecture:
Physical Disks
      |
      v
Hardware RAID Controller
      |
      v
RAID Array
      |
      v
Virtual Drive
      |
      v
Linux Block Device
      |
      v
GPT Partition (optional)
      |
      v
LVM Physical Volume (PV)
      |
      v
Volume Group (VG)
      |
      v
Logical Volume (LV)
      |
      v
XFS / EXT4 Filesystem
      |
      v
Mount Point (/data, /backup, /home)
Not every storage design requires every layer. For example, a filesystem may be created directly on a RAID virtual drive or partition without LVM.
3. Physical Storage Layer
Physical disks provide the underlying storage capacity.
Important disk properties:
Model and manufacturer.
Serial number.
Capacity.
Interface type.
Health and operational status.
Controller and enclosure location.
Useful inspection commands:
lsblk -o NAME,SIZE,TYPE,MODEL,SERIAL
fdisk -l
cat /proc/partitions
lsscsi
Disk names such as /dev/sda and /dev/sdb may change between systems or after hardware changes. Always verify disk identity before performing operations.
4. Hardware RAID Architecture
Hardware RAID is managed by a dedicated RAID controller.
Common enterprise RAID levels:
RAIDMinimum DisksFault TolerancePurposeRAID 02NonePerformanceRAID 121 disk in a two-disk mirrorMirroringRAID 531 diskParity and capacityRAID 642 disksAdditional fault toleranceRAID 104Depends on mirror-pair failuresPerformance and redundancy
The RAID controller presents configured virtual drives to Linux as block devices.
Example controller family:
Broadcom / LSI MegaRAID SAS.
Controller inspection utilities may include:
MegaRAID CLI.
StorCLI.
PercCLI, depending on the controller and vendor packaging.
Example commands:
perccli64 show
perccli64 /c0/vall show
perccli64 /c0/eall/sall show
These commands are for inspection. Actual controller commands depend on the installed utility and hardware.
5. Software RAID Architecture
Linux software RAID is commonly managed using mdadm.
Architecture:
Physical Disks / Partitions
          |
          v
      mdadm RAID
          |
          v
      /dev/mdX
          |
          v
     Filesystem or LVM
          |
          v
       Mount Point
Useful commands:
cat /proc/mdstat
mdadm --detail --scan
mdadm --detail /dev/mdX
Hardware RAID and software RAID are alternative implementation approaches. They should not be confused with each other.
6. Linux Block Device Layer
Linux detects storage devices and exposes them through block-device interfaces.
Examples:
/dev/sda
/dev/sdb
/dev/md0
/dev/mapper/vg_data-lv_data
Useful commands:
lsblk
lsblk -f
blkid
fdisk -l
These commands help identify devices, partitions, filesystem signatures and storage relationships.
7. LVM Architecture
LVM provides flexible storage allocation.
Its main components are:
Physical Volume (PV): A disk or partition initialized for LVM.
Volume Group (VG): A storage pool formed from one or more PVs.
Logical Volume (LV): A virtual block device allocated from a VG.
Architecture:
Disk / Partition / RAID Device
              |
              v
             PV
              |
              v
             VG
              |
              v
             LV
              |
              v
        Filesystem
              |
              v
          Mount Point
Example inspection:
pvs
vgs
lvs
pvdisplay
vgdisplay
lvdisplay
LVM allows administrators to extend logical volumes when suitable free capacity is available.
LVM alone does not provide RAID-style disk redundancy.
8. RAID + LVM Integration
A common enterprise design combines RAID and LVM.
Physical Disks
      |
      v
Hardware RAID Controller
      |
      v
RAID Virtual Drive
      |
      v
Linux Block Device
      |
      v
LVM Physical Volume
      |
      v
Volume Group
      |
      v
Logical Volume
      |
      v
XFS Filesystem
      |
      v
/data
In this design:
RAID provides the configured disk redundancy and performance characteristics.
LVM provides flexible logical storage allocation.
XFS provides the filesystem.
The mount point makes the filesystem accessible to applications and users.
A separate design can use Linux software RAID (mdadm) as the underlying device instead of hardware RAID.
9. Filesystem and Mount Layer
A filesystem organizes data within a block device.
Common Linux filesystems:
XFS.
EXT4.
Example XFS inspection:
df -hT
xfs_info /data
blkid
Persistent mounting is normally configured in /etc/fstab.
Example using a UUID placeholder:
UUID=<FILESYSTEM_UUID> /data xfs defaults 0 0
Validate configuration:
findmnt --verify --verbose
findmnt /data
Use the actual filesystem UUID. Never copy the placeholder directly.
10. Enterprise Storage Design Considerations
Before implementing a storage design, evaluate:
Required usable capacity.
Performance and workload requirements.
RAID fault tolerance.
Disk failure and rebuild procedures.
LVM allocation strategy.
Filesystem requirements.
Backup and recovery arrangements.
Monitoring and alerting.
Change approval and rollback planning.
Important distinction:
RAID provides availability against certain disk failures. It does not protect against accidental deletion, malware, filesystem corruption or every hardware failure.
Independent backups and tested recovery procedures remain necessary.
11. Practical Learning Outcomes
After completing this architecture study, an administrator should understand:
Physical disk identification.
Hardware RAID architecture.
Software RAID architecture.
Linux block-device mapping.
RAID and LVM integration.
PV, VG and LV relationships.
XFS and EXT4 filesystems.
UUID-based persistent mounting.
Storage monitoring and troubleshooting.
12. Interview Questions
What is the difference between hardware RAID and software RAID?
What is a RAID virtual drive?
What is the purpose of a RAID controller?
How does Linux detect a RAID virtual drive?
What are the three main LVM components?
Can LVM replace RAID?
What is the relationship between RAID and LVM?
Can LVM be created directly on a RAID virtual drive?
Why is UUID preferred in /etc/fstab?
Why is RAID not a replacement for backup?
