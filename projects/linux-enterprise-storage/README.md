# Linux Enterprise Storage Management
 
## Project Overview
 
This project documents practical Linux storage administration using enterprise server hardware and Red Hat Enterprise Linux.
 
The project covers RAID controller inspection, physical disk identification, Linux block-device management, LVM inspection, GPT partitioning, XFS filesystems, and persistent filesystem mounting.
 
## Technologies
 
- Red Hat Enterprise Linux 7.9
- Red Hat Enterprise Linux 9.x (learning lab)
- Linux storage administration
- Broadcom / LSI MegaRAID
- RAID architecture
- LVM (PV, VG, LV)
- GPT partitioning
- XFS filesystem
- UUID-based mounting
- Bash scripting
 
## Project Objectives
 
1. Understand enterprise RAID controller architecture.
2. Identify physical disks and Linux block devices.
3. Inspect existing RAID virtual drives.
4. Understand existing LVM metadata.
5. Plan additional storage allocation.
6. Create GPT partitions and XFS filesystems in a controlled lab.
7. Configure persistent mounts using UUID.
8. Verify storage availability and troubleshoot common issues.
 
## Architecture
 
Physical Disks
      |
RAID Controller
      |
RAID Virtual Drives
      |
Linux Block Devices
      |
GPT Partitions
      |
LVM or Filesystem
      |
Mount Points
 
Note: RAID and LVM are separate technologies. LVM does not provide disk redundancy by itself.
 
## Project Documentation
 
See [Storage Administration Runbook](docs/storage-runbook.md).
 
## Inspection Script
 
Run the read-only inspection script:
 
```bash
bash scripts/storage-inspection.sh
 
## Documentation
 
- docs/storage-runbook.md
- docs/implementation-summary.md
- scripts/storage-inspection.sh
- screenshots/ (sanitized screenshots only)
 
## Validation
 
Validate the inspection script:
 
```bash
bash -n scripts/storage-inspection.sh
