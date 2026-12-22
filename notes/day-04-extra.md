# RAID and LVM – Complete Linux Storage Management
 
## 1. RAID Introduction
 
RAID = Redundant Array of Independent Disks.
 
RAID combines multiple physical disks to improve:
- Data availability
- Storage performance
- Disk redundancy
 
RAID is not a replacement for backup.
 
### RAID Levels
 
| RAID Level | Minimum Disks | Usable Capacity (Equal Size Disks) | Fault Tolerance | Main Purpose |
|---|---:|---|---|---|
| RAID 0 | 2 | N disks | 0 disks | Performance |
| RAID 1 | 2 | 50% | 1 disk | Mirroring |
| RAID 5 | 3 | N-1 disks | 1 disk | Parity |
| RAID 6 | 4 | N-2 disks | 2 disks | Double parity |
| RAID 10 | 4 | Approximately 50% | Depends on failed disks | Performance and redundancy |
 
## 2. RAID Architecture
 
Physical Disks
       |
    RAID Array
       |
   Filesystem
       |
   Mount Point
 
RAID can be implemented through hardware RAID controllers or software RAID.
 
## 3. RAID Types
 
### RAID 0 – Striping
- Data is distributed across multiple disks.
- High performance.
- No redundancy.
- Failure of one disk can destroy the array's data.
 
### RAID 1 – Mirroring
- Data is copied to another disk.
- One disk can fail in a two-disk mirror without losing availability.
- Usable capacity is approximately 50%.
 
### RAID 5 – Striping with Distributed Parity
- Minimum three disks.
- Can tolerate one disk failure.
- Usable capacity equals N-1 disks.
- Write performance has parity overhead.
 
### RAID 6 – Double Parity
- Minimum four disks.
- Can tolerate two disk failures.
- Usable capacity equals N-2 disks.
 
### RAID 10 – Mirroring + Striping
- Minimum four disks.
- Combines RAID 1 and RAID 0.
- Good performance and redundancy.
- Can tolerate multiple disk failures if they are not in the same mirror pair.
 
## 4. LVM Introduction
 
LVM = Logical Volume Management.
 
LVM provides flexible storage allocation and management.
 
### LVM Components
 
1. PV – Physical Volume
2. VG – Volume Group
3. LV – Logical Volume
4. Filesystem – XFS or EXT4
5. Mount Point – Example: /, /data, /home
 
### LVM Architecture
 
Physical Disk / Partition
          |
          PV
          |
          VG
          |
          LV
          |
      Filesystem
          |
      Mount Point
 
## 5. RAID vs LVM Comparison
 
| Feature | RAID | LVM |
|---|---|---|
| Main purpose | Redundancy and performance | Flexible storage management |
| Disk pooling | Creates RAID arrays | Creates volume groups |
| Mirroring | Supported by selected RAID levels | Not inherently |
| Parity | RAID 5/6 | No |
| Logical volumes | Not its primary function | Yes |
| Extend root filesystem | Depends on available array capacity | Possible using VG free space |
| Snapshot | Platform dependent | Supported |
| Disk failure protection | Depends on RAID level | No inherent protection |
| Backup replacement | No | No |
 
## 6. RAID + LVM Architecture
 
Physical Disks
      |
  RAID Controller / Software RAID
      |
    RAID Device
      |
      PV
      |
      VG
      |
      LV
      |
  Filesystem
      |
  Mount Point
 
RAID provides redundancy and LVM provides flexible logical storage management.
 
## 7. Important RHEL LVM Commands
 
### Inspect Storage
 
```bash
lsblk
lsblk -f
df -hT
blkid
fdisk -l
pvs
vgs
lvs
pvdisplay
vgdisplay
lvdisplay

