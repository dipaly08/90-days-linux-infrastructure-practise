Day 4 – Linux Storage, Filesystems and LVM
Date: 22 December 2026
Platform: RHEL 9.6
Career Track: Linux Infrastructure Engineer
1. Learning Objectives
Understand Linux disk and storage architecture.
Identify disks, partitions and filesystems.
Understand GPT and MBR partition tables.
Learn filesystem creation and mounting.
Understand LVM architecture.
Learn persistent filesystem mounting.
Understand logical volume extension.
2. Disk Identification Commands
lsblk
lsblk -f
fdisk -l
df -hT
blkid
Command explanations
lsblk: Displays block devices.
lsblk -f: Displays filesystem types and UUIDs.
fdisk -l: Lists disk partition information.
df -hT: Displays filesystem usage and types.
blkid: Displays filesystem UUID and labels.
3. Partition Management
Linux partitioning concepts:
Disk
Partition table
Primary partition
Extended and logical partitions (MBR)
GPT partition table
Important command:
fdisk /dev/DEVICE
Replace DEVICE only after identifying a confirmed unused lab disk.
4. Filesystem Management
Example XFS filesystem creation:
mkfs.xfs /dev/DEVICE1
Mounting:
mkdir -p /mnt/storage
mount /dev/DEVICE1 /mnt/storage
Verify:
df -hT
findmnt /mnt/storage
Unmount:
umount /mnt/storage
5. LVM Architecture
LVM consists of:
Physical Volume (PV)
Volume Group (VG)
Logical Volume (LV)
Filesystem
LVM inspection
pvs
vgs
lvs
pvdisplay
vgdisplay
lvdisplay
LVM creation example
Only on confirmed unused lab devices:
pvcreate /dev/DEVICE1
vgcreate vg_lab /dev/DEVICE1
lvcreate -L 2G -n lv_data vg_lab
mkfs.xfs /dev/vg_lab/lv_data
6. Logical Volume Extension
Example:
lvextend -L +1G /dev/vg_lab/lv_data
xfs_growfs /mountpoint
For XFS, grow the mounted filesystem using xfs_growfs.
7. Persistent Mounting
Find the filesystem UUID:
blkid
Edit:
vi /etc/fstab
Example entry:
UUID=YOUR-FILESYSTEM-UUID /mnt/storage xfs defaults 0 0
Validate before reboot:
mount -a
findmnt --verify
8. Important Safety Rules
Never format the operating-system disk accidentally.
Verify disk names and sizes before partitioning.
Back up important data before storage changes.
Use UUIDs in /etc/fstab.
Validate /etc/fstab before rebooting.
Never run destructive LVM commands on production volumes without an approved change and backup.
9. Day 4 Status
Learning notes: Prepared.
Hands-on verification: Pending actual command outputs and lab confirmation.
GitHub portfolio: Documentation prepared for review and commit.
10. Key Takeaway
Linux storage administration requires understanding disks, partitions, filesystems, mount points and LVM. These skills are essential for Linux system administration and infrastructure engineering.
