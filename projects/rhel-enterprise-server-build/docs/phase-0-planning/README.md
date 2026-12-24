# Phase 0 - Enterprise RHEL 8.10 Pre-Deployment Planning
 
## 1. Objective
 
This phase defines the hardware, firmware, network, storage,
security, and backup requirements before deploying an
enterprise Red Hat Enterprise Linux 8.10 server.
 
## 2. Deployment Workflow
 
```mermaid
flowchart TD
    A["Hardware Verification"] --> B["BIOS and Firmware Review"]
    B --> C["iDRAC Management Setup"]
    C --> D["Network Planning"]
    D --> E["RAID Design"]
    E --> F["LVM and Partition Planning"]
    F --> G["Security Baseline"]
    G --> H["Backup and Recovery Plan"]
    H --> I["Pre-Deployment Approval"]
```
 
## 3. Hardware Verification
 
### CPU Information
 
Commands:
 
```bash
lscpu
lscpu | grep -E 'Model name|Socket|Core|Thread|Virtualization'
```
 
Record:
- CPU model
- Number of sockets
- Cores and threads
- Virtualization support
 
### Memory Information
 
```bash
free -h
cat /proc/meminfo
dmidecode -t memory
```
 
Record:
- Total RAM
- Available RAM
- DIMM configuration
- Memory capacity and speed
 
### Disk Information
 
```bash
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT,MODEL
lsblk -f
fdisk -l
df -hT
blkid
```
 
Record:
- Disk model
- Disk capacity
- Disk type
- RAID virtual disk
- Existing partitions
- Filesystem types
 
### Network Hardware
 
```bash
ip -br link
ip -br address
ip route
lspci | grep -i ethernet
```
 
For a selected interface:
 
```bash
ethtool INTERFACE_NAME
```
 
Replace INTERFACE_NAME with the actual interface name.
 
## 4. BIOS and Firmware Planning
 
Review:
- BIOS version
- Firmware compatibility
- UEFI or Legacy boot mode
- Boot sequence
- Virtualization support
- Power management settings
 
Commands:
 
```bash
dmidecode -t bios
dmidecode -t system
ls /sys/firmware/efi
```
 
Firmware updates require approved maintenance windows
and a recovery plan.
 
## 5. iDRAC Management Planning
 
Review:
- iDRAC firmware version
- Dedicated management interface
- Management IP configuration
- Administrator access
- Virtual console availability
- Virtual media functionality
 
Security requirements:
- Use a dedicated management network.
- Restrict access to authorized administrators.
- Use strong unique credentials.
- Do not expose iDRAC directly to the public internet.
 
Never publish real iDRAC addresses or credentials.
 
## 6. Network Planning
 
Example values for documentation only:
 
| Parameter | Example |
|---|---|
| Hostname | linux-server01.example.local |
| IP address | 192.0.2.10 |
| Subnet prefix | 24 |
| Gateway | 192.0.2.1 |
| DNS | 192.0.2.53 |
| VLAN | 100 |
| Interface | eno1 |
 
Commands:
 
```bash
ip -br address
ip route
nmcli device status
nmcli connection show
```
 
Verify the approved:
- IP address
- Subnet
- Default gateway
- DNS servers
- VLAN
- Hostname
- Network interface
 
## 7. RAID Design and Comparison
 
RAID selection depends on workload, disk count,
capacity, performance, and redundancy requirements.
 
| RAID | Minimum Disks | Redundancy | Main Purpose |
|---|---:|---|---|
| RAID 0 | 2 | None | Striping and performance |
| RAID 1 | 2 | 1 disk per mirror | Mirroring |
| RAID 5 | 3 | 1 disk failure | Parity |
| RAID 6 | 4 | 2 disk failures | Dual parity |
| RAID 10 | 4 | Depends on mirror pairs | Performance and redundancy |
 
Important:
- RAID 0 is NOT mirroring.
- RAID 1 provides mirroring.
- RAID 10 combines mirroring and striping.
- RAID is not a backup.
- Confirm the actual controller configuration before deployment.
 
## 8. LVM and Partition Planning
 
Proposed logical layout:
 
| Mount Point | Purpose |
|---|---|
| / | Operating system |
| /home | User home directories |
| /var | Logs and variable data |
| /eda | EDA applications and tools |
| /backup | Backup storage |
| swap | Virtual memory |
 
Example LVM architecture:
 
```mermaid
flowchart TD
    A["Physical Disks"] --> B["RAID Virtual Disk"]
    B --> C["Physical Volume"]
    C --> D["Volume Group"]
    D --> E["Root Logical Volume"]
    D --> F["Home Logical Volume"]
    D --> G["EDA Logical Volume"]
    D --> H["Backup Logical Volume"]
    D --> I["Swap Logical Volume"]
```
 
Inspection commands:
 
```bash
lsblk -f
pvs
vgs
lvs -a
df -hT
```
 
LVM provides flexible storage management.
RAID provides disk-level redundancy or performance.
 
## 9. Security Baseline Planning
 
Planned controls:
 
- SELinux enforcing mode
- firewalld enabled
- Restricted SSH access
- Named administrator accounts
- Least-privilege sudo
- Password policy
- Audit logging
- Time synchronization
- Approved package repositories
- Security updates
 
Initial inspection:
 
```bash
getenforce
systemctl status firewalld
systemctl status sshd
systemctl status chronyd
```
 
Do not disable authentication methods or change firewall
rules until alternate access and recovery are verified.
 
## 10. Backup and Recovery Planning
 
Define:
- Backup scope
- Backup destination
- Backup schedule
- Retention policy
- Recovery procedure
- Recovery Point Objective (RPO)
- Recovery Time Objective (RTO)
 
Backup requirements:
- Maintain independent backup copies.
- Verify backup integrity.
- Test restoration.
- Do not treat RAID as a backup.
 
## 11. Pre-Deployment Approval Checklist
 
- [ ] Hardware inventory completed
- [ ] CPU and RAM verified
- [ ] Disk inventory completed
- [ ] NIC and network hardware verified
- [ ] BIOS and firmware reviewed
- [ ] iDRAC access reviewed
- [ ] Network plan approved
- [ ] RAID level approved
- [ ] LVM layout approved
- [ ] Partition plan approved
- [ ] Security baseline approved
- [ ] Backup and recovery plan approved
- [ ] Deployment authorization received
 
## 12. Phase Completion Criteria
 
Phase 0 is complete when:
1. Hardware information is documented.
2. Network and hostname plans are approved.
3. RAID and LVM designs are confirmed.
4. Security requirements are documented.
5. Backup and recovery plans are approved.
6. Deployment approval is recorded.
