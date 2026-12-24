# Phase 5 - Enterprise RHEL 8.10 Storage and Filesystem Management
 
## 1. Objective
 
Design, inspect, configure and maintain enterprise Linux storage
using RAID, LVM, XFS/ext4 filesystems and persistent mounts.
 
## 2. Storage Architecture
 
```mermaid
flowchart TD
    A["Physical Disks"] --> B["RAID Controller"]
    B --> C["RAID Virtual Disk"]
    C --> D["Linux Block Device"]
    D --> E["Physical Volume"]
    E --> F["Volume Group"]
    F --> G["Logical Volume"]
    G --> H["Filesystem"]
    H --> I["Mount Point"]
    I --> J["Application Data"]
```
 
## 3. Storage Concepts
 
| Technology | Purpose |
|---|---|
| RAID | Disk redundancy or performance |
| LVM | Flexible storage allocation |
| PV | Physical Volume |
| VG | Volume Group |
| LV | Logical Volume |
| XFS | Scalable Linux filesystem |
| ext4 | General-purpose Linux filesystem |
| fstab | Persistent filesystem mount configuration |
| UUID | Filesystem identifier |
 
## 4. Storage Inspection
 
Start with read-only inspection:
 
```bash
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT,MODEL
lsblk -f
blkid
fdisk -l
df -hT
findmnt
pvs
vgs
lvs -a -o +devices
```
 
Inspect block devices:
 
```bash
cat /proc/partitions
ls -l /dev/disk/by-uuid/
```
 
Record:
- Physical disk capacity
- RAID virtual disk capacity
- Partition layout
- Filesystem type
- PV, VG and LV names
- Free VG space
- Current mount points
 
## 5. RAID Design
 
| RAID | Minimum Disks | Fault Tolerance | Use |
|---|---:|---|---|
| RAID 0 | 2 | None | Performance |
| RAID 1 | 2 | One disk per mirror | Mirroring |
| RAID 5 | 3 | One disk | Capacity and redundancy |
| RAID 6 | 4 | Two disks | Higher redundancy |
| RAID 10 | 4 | Depends on mirror pairs | Performance and redundancy |
 
Important:
- RAID 0 is striping, not mirroring.
- RAID is not a backup.
- Confirm controller configuration and disk health.
- Never initialize or delete an existing RAID configuration
  without verified backups and approved change control.
 
## 6. LVM Architecture and Commands
 
### Inspect existing LVM
 
```bash
pvs
vgs
lvs
pvdisplay
vgdisplay
lvdisplay
```
 
### Understand the workflow
 
```mermaid
flowchart LR
    A["Disk or Partition"] --> B["pvcreate"]
    B --> C["vgcreate"]
    C --> D["lvcreate"]
    D --> E["mkfs"]
    E --> F["mount"]
```
 
The commands above describe a new-storage workflow.
Do not execute them against existing production devices.
 
### Example commands - LAB ONLY
 
Use only a verified disposable lab disk:
 
```bash
pvcreate /dev/VERIFIED_LAB_DEVICE
vgcreate vg_lab /dev/VERIFIED_LAB_DEVICE
lvcreate -L 5G -n lv_data vg_lab
```
 
These commands modify storage metadata.
Never copy the example device name blindly.
 
## 7. Filesystem Management
 
Inspect filesystem types:
 
```bash
df -hT
lsblk -f
blkid
```
 
Filesystem comparison:
 
| Feature | XFS | ext4 |
|---|---|---|
| Online growth | Yes | Yes |
| Shrink | Not supported | Offline procedure |
| Typical use | Enterprise RHEL default | General-purpose |
| Repair tool | xfs_repair | e2fsck |
 
Formatting examples - disposable lab devices only:
 
```bash
mkfs.xfs /dev/VERIFIED_LAB_LV
mkfs.ext4 /dev/VERIFIED_LAB_LV
```
 
WARNING: Formatting destroys existing filesystem data.
 
## 8. Mount Management
 
Inspect:
 
```bash
findmnt
mount
df -hT
```
 
Create a mount point:
 
```bash
mkdir -p /data
```
 
Temporary mount example:
 
```bash
mount /dev/VERIFIED_LAB_LV /data
```
 
Check:
 
```bash
findmnt /data
df -hT /data
```
 
## 9. Persistent Mounts - /etc/fstab
 
Find filesystem UUID:
 
```bash
blkid
```
 
Example fstab entry:
 
```text
UUID=REPLACE-WITH-REAL-UUID /data xfs defaults 0 0
```
 
Before editing:
 
```bash
cp -a /etc/fstab /etc/fstab.backup
cat /etc/fstab
```
 
Validate after an approved edit:
 
```bash
findmnt --verify
```
 
For an approved new mount, test carefully:
 
```bash
mount -a
findmnt
```
 
Never add an unverified UUID or filesystem type.
Incorrect fstab entries can cause boot problems.
 
## 10. LVM Online Expansion
 
First inspect:
 
```bash
df -hT
lsblk -f
pvs
vgs
lvs -a -o lv_name,vg_name,lv_size,devices
```
 
If the correct VG has free space and the LV/filesystem
are identified, an approved expansion can use:
 
```bash
lvextend -r -L +5G /dev/VG_NAME/LV_NAME
```
 
Replace the placeholders with verified names.
 
The -r option requests filesystem resizing as part
of the logical volume extension.
 
Verify:
 
```bash
lvs
df -hT
```
 
Important:
- Confirm backups and free VG space first.
- Do not guess the LV device path.
- XFS cannot be shrunk.
- Do not confuse increasing a virtual disk with expanding an LV.
 
## 11. Storage Permissions
 
Example:
 
```bash
groupadd storage_users
mkdir -p /data/shared
chown root:storage_users /data/shared
chmod 2770 /data/shared
```
 
Verify:
 
```bash
ls -ld /data/shared
getent group storage_users
```
 
Use ACLs when finer-grained permissions are required:
 
```bash
getfacl /data/shared
```
 
## 12. Storage Performance Inspection
 
Read-only inspection:
 
```bash
iostat -xz 1 3
vmstat 1 3
lsblk -o NAME,SIZE,ROTA,TYPE
```
 
The sysstat package provides iostat on RHEL.
 
For a disposable lab file only, a basic write test can use:
 
```bash
dd if=/dev/zero of=/data/storage-test.bin \
  bs=1M count=100 oflag=direct status=progress
```
 
Remove only the test file you created:
 
```bash
rm -f /data/storage-test.bin
```
 
Do not run destructive or high-load benchmarks on production
storage without approval.
 
## 13. Troubleshooting
 
| Problem | Investigation |
|---|---|
| Disk not visible | lsblk, controller health |
| VG has no free space | vgs, pvs |
| LV full | lvs, df -hT |
| Filesystem not mounted | findmnt, journalctl -b |
| fstab boot problem | findmnt --verify |
| XFS issue | xfs_info, xfs_repair assessment |
| ext4 issue | tune2fs, e2fsck assessment |
| I/O errors | dmesg, journalctl -k |
| Slow storage | iostat -xz |
 
Never run filesystem repair against a mounted filesystem
when the repair tool requires it to be unmounted.
 
## 14. Backup and Recovery
 
- Maintain backups independent of RAID.
- Document storage layout.
- Record filesystem UUIDs.
- Test restore procedures.
- Verify backup integrity.
- Document recovery steps and RPO/RTO.
 
## 15. Interview Questions
 
1. What is the difference between RAID and LVM?
2. What is a PV, VG and LV?
3. What is the difference between XFS and ext4?
4. Can XFS be shrunk?
5. How do you extend an LV online?
6. What is the purpose of /etc/fstab?
7. Why are UUIDs useful?
8. What is the difference between mount and findmnt?
9. How do you troubleshoot Linux I/O errors?
10. Why is RAID not a backup?
 
## 16. Completion Checklist
 
- [ ] Disk inventory inspected
- [ ] RAID design reviewed
- [ ] PV, VG and LV understood
- [ ] Filesystem types identified
- [ ] Mount configuration reviewed
- [ ] fstab validation understood
- [ ] LVM expansion practiced in lab
- [ ] Permissions verified
- [ ] Storage performance inspected
- [ ] Backup and recovery reviewed
 
## 17. Completion Criteria
 
Phase 5 is complete when storage architecture, inspection,
filesystem management, LVM expansion and recovery practices
have been documented and safely validated.
