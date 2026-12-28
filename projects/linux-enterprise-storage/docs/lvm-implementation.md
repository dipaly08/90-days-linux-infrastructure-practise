Enterprise Linux LVM Implementation Guide
1. Introduction
Logical Volume Management (LVM) provides flexible storage allocation and administration in Linux.
LVM allows administrators to combine storage devices into a storage pool and allocate logical volumes for filesystems and applications.
LVM is supported by Red Hat Enterprise Linux.
2. LVM Architecture
Physical Disk / Partition / RAID Device
                 |
                 v
          Physical Volume (PV)
                 |
                 v
           Volume Group (VG)
                 |
                 v
          Logical Volume (LV)
                 |
                 v
           XFS / EXT4
                 |
                 v
             Mount Point
Components
PV: Physical Volume, initialized for LVM.
VG: Volume Group, a pool of storage made from one or more PVs.
LV: Logical Volume, allocated from a VG.
Filesystem: Organizes data on an LV.
Mount point: Makes the filesystem accessible.
3. Initial Storage Inspection
Before any modification, inspect the system:
lsblk
lsblk -f
fdisk -l
blkid
df -hT
pvs
vgs
lvs
Inspect LVM relationships:
pvdisplay
vgdisplay
lvdisplay
lvs -a -o lv_name,vg_name,lv_size,devices
Never assume an unmounted disk is empty.
4. Physical Volume Creation
For a verified, empty lab disk or partition:
pvcreate /dev/VERIFIED_PARTITION
Verify:
pvs
pvdisplay
Warning: pvcreate writes LVM metadata. Never use it on an unverified disk containing existing data or required LVM metadata.
5. Volume Group Creation
Create a volume group:
vgcreate vg_data /dev/VERIFIED_PARTITION
Verify:
vgs
vgdisplay vg_data
A VG can contain multiple PVs.
6. Logical Volume Creation
Create a 10 GB logical volume:
lvcreate -L 10G -n lv_data vg_data
Verify:
lvs
lvdisplay /dev/vg_data/lv_data
Check the underlying device:
lsblk
7. Filesystem Creation
For a new LV without existing required data:
mkfs.xfs /dev/vg_data/lv_data
Check filesystem information:
blkid /dev/vg_data/lv_data
lsblk -f
Warning: Formatting destroys existing filesystem data.
8. Mount Configuration
Create the mount point:
mkdir -p /data
Mount the filesystem:
mount /dev/vg_data/lv_data /data
Verify:
findmnt /data
df -hT /data
9. Persistent Mount Using UUID
Find the filesystem UUID:
blkid /dev/vg_data/lv_data
Back up the existing configuration:
cp -p /etc/fstab /etc/fstab.bak
Add an entry using the actual UUID:
UUID=<FILESYSTEM_UUID> /data xfs defaults 0 0
Validate:
findmnt --verify --verbose
Do not reboot until the mount configuration has been checked and the recovery plan is ready.
10. Extending a Volume Group
If a verified new PV is available:
pvcreate /dev/VERIFIED_PARTITION
vgextend vg_data /dev/VERIFIED_PARTITION
Check free capacity:
pvs
vgs
Do not add a device until its identity, existing metadata and intended use have been verified.
11. Extending a Logical Volume
Check the current LV and VG:
lvs
vgs
Example: extend an LV by 5 GB and grow its supported filesystem:
lvextend -r -L +5G /dev/vg_data/lv_data
Verify:
lvs
df -hT /data
The -r option requests filesystem resizing along with the LV extension. Confirm filesystem and tool support before using it.
12. Root Filesystem Expansion
Inspect the root filesystem:
df -hT /
lsblk -f
pvs
vgs
lvs -a -o lv_name,vg_name,lv_size,devices
If the root LV's VG has sufficient free space, a suitable LV extension may be possible.
Example only:
lvextend -r -L +5G /dev/VG_NAME/LV_NAME
Verify:
df -hT /
lvs
Always confirm the actual root LV, VG free space and filesystem type first.
13. LVM Snapshots
LVM supports snapshots that can preserve a point-in-time view of a logical volume.
Example syntax:
lvcreate -L 2G -s -n lv_data_snapshot /dev/vg_data/lv_data
Inspect:
lvs -a
Important considerations:
Snapshot capacity must be planned.
Monitor snapshot usage.
A snapshot is not an independent backup.
A full or invalid snapshot can become unusable.
Snapshot behavior depends on the LVM snapshot type and configuration.
14. LVM Troubleshooting
ProblemUseful commandsPV not detectedpvs, pvdisplay, lsblkVG not foundvgs, vgdisplayLV not foundlvs, lvdisplayNo free VG spacevgs, pvsFilesystem size mismatchdf -hT, lvsMount failurefindmnt, blkid, journalctl -xeDevice I/O errorsdmesg -T
Do not run recovery or metadata-changing commands without understanding the current storage state and recovery options.
15. Production Safety
Verify physical disk identity and serial number.
Inspect existing PV, VG and LV relationships.
Confirm the correct target device.
Check independent backups.
Obtain production change approval.
Maintain a rollback and recovery plan.
Avoid destructive commands on unverified devices.
Verify filesystem and mount configuration after changes.
Monitor storage health and available capacity.
16. Practical Learning Outcomes
After completing this guide, an administrator should understand:
LVM architecture.
Physical volume administration.
Volume group creation and extension.
Logical volume creation and resizing.
XFS filesystem administration.
UUID-based persistent mounting.
Root filesystem expansion.
LVM snapshots.
Storage verification and troubleshooting.
17. Interview Questions
What is LVM?
What are PV, VG and LV?
How do you identify existing LVM devices?
How do you create a physical volume?
How do you extend a volume group?
How do you extend a logical volume?
What does lvextend -r do?
How do you expand an XFS filesystem?
What is an LVM snapshot?
Can an LVM snapshot replace an independent backup?
How do you investigate a missing volume group?
How does LVM work on top of a RAID virtual drive?
