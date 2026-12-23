
# Day 5 – Linux Boot Process and systemd

## Screenshots
![Systemd PID 1](../projects/linux-enterprise-storage/screenshots/day-05/02-systemd-pid1.png)
![Default Target](../screenshots/day-05/03-default-target.png)
![SSH Service Status](../screenshots/day-05/04-sshd-status.png)
![Journalctl Logs](../screenshots/day-05/05-journalctl.png)
![Boot Analysis](../screenshots/day-05/06-boot-analysis.png)

 
**Date:** 23 December 2026  
**Platform:** RHEL 9.6  
**Training:** 90 Days Linux Infrastructure Engineer Preparation
 
---
 
# 1. Learning Objectives
 
- Understand the Linux boot process.
- Understand BIOS and UEFI.
- Understand GRUB2 bootloader.
- Understand Linux kernel initialization.
- Understand initramfs.
- Understand systemd architecture.
- Understand systemd targets.
- Manage Linux services.
- Troubleshoot failed services.
- Analyze system boot performance.
 
# 2. Linux Boot Process
 
The Linux boot process consists of several stages:
 
1. BIOS/UEFI – Initializes hardware.
2. GRUB2 – Loads the selected kernel and initramfs.
3. Kernel – Initializes CPU, memory and hardware.
4. initramfs – Provides temporary root filesystem and required drivers.
5. systemd – Starts services and reaches the configured target.
6. Login – Provides command-line or graphical access.
 
## Boot Process Diagram
 
```mermaid
flowchart TD
    A[Power ON] --> B[BIOS / UEFI]
    B --> C[GRUB2 Bootloader]
    C --> D[Linux Kernel]
    D --> E[initramfs]
    E --> F[Switch to Real Root Filesystem]
    F --> G[systemd PID 1]
    G --> H[Start System Services]
    H --> I[Reach Default Target]
    I --> J[Login Screen / Terminal]
```
 
# 3. BIOS and UEFI
 
## BIOS
- Traditional firmware interface.
- Performs hardware initialization.
- Loads the bootloader.
 
## UEFI
- Modern firmware interface.
- Supports EFI System Partition.
- Supports modern boot management.
 
Useful commands:
 
```bash
ls /sys/firmware/efi
efibootmgr -v
```
 
Note: efibootmgr may require installation and UEFI boot mode.
 
# 4. GRUB2 Bootloader
 
GRUB2 loads the Linux kernel and initramfs.
 
Important files:
 
```bash
ls -l /boot
ls -l /boot/grub2
ls -l /boot/efi/EFI
```
 
Inspect GRUB configuration:
 
```bash
cat /etc/default/grub
grubby --default-kernel
grubby --info=ALL
```
 
Do not manually modify generated GRUB configuration without understanding the recovery procedure.
 
# 5. Linux Kernel
 
The kernel manages:
- CPU
- Memory
- Hardware
- Device drivers
- Processes
- Filesystems
 
Commands:
 
```bash
uname -a
uname -r
hostnamectl
cat /proc/version
lsmod
```
 
View kernel messages:
 
```bash
dmesg
dmesg -T
dmesg -T | tail -50
```
 
# 6. initramfs
 
initramfs is a temporary root filesystem used during early boot.
 
Inspect:
 
```bash
ls -lh /boot/initramfs-*
lsinitrd
```
 
The initramfs contains drivers and tools needed to locate and mount the real root filesystem.
 
# 7. systemd Introduction
 
systemd is the system and service manager in RHEL 9.
 
It runs as PID 1 and manages:
- Services
- Mount points
- Targets
- Sockets
- Timers
- System startup
 
Check PID 1:
 
```bash
ps -p 1 -o pid,comm,args
```
 
Expected process:
 
```text
PID  COMMAND  COMMAND
1    systemd  /usr/lib/systemd/systemd
```
 
# 8. systemd Architecture
 
```mermaid
flowchart TD
    A[systemd PID 1] --> B[Service Units]
    A --> C[Target Units]
    A --> D[Mount Units]
    A --> E[Socket Units]
    A --> F[Timer Units]
    B --> G[Running Services]
    C --> H[System Operating State]
```
 
# 9. systemd Targets
 
| Target | Purpose |
|---|---|
| graphical.target | Graphical login |
| multi-user.target | Multi-user command-line mode |
| rescue.target | Rescue mode |
| emergency.target | Emergency maintenance |
| poweroff.target | Shutdown |
| reboot.target | Restart |
 
Check default target:
 
```bash
systemctl get-default
```
 
Check active targets:
 
```bash
systemctl list-units --type=target --state=active
```
 
List all available targets:
 
```bash
systemctl list-unit-files --type=target
```
 
# 10. Important systemctl Commands
 
## Check service status
 
```bash
systemctl status sshd
systemctl is-active sshd
systemctl is-enabled sshd
```
 
## Start and stop services
 
```bash
systemctl start sshd
systemctl stop sshd
systemctl restart sshd
systemctl reload sshd
```
 
## Enable and disable services
 
```bash
systemctl enable sshd
systemctl disable sshd
```
 
Enable a service immediately and at boot:
 
```bash
systemctl enable --now sshd
```
 
## List services
 
```bash
systemctl list-units --type=service
systemctl list-unit-files --type=service
systemctl --failed
```
 
Important:
- start = starts now.
- enable = starts automatically at boot.
- restart = stops and starts again.
- reload = reloads service configuration if supported.
 
# 11. Practical Lab – SSH Service
 
Check SSH service:
 
```bash
systemctl status sshd
```
 
Check whether it is running:
 
```bash
systemctl is-active sshd
```
 
Check whether it is enabled:
 
```bash
systemctl is-enabled sshd
```
 
Restart SSH:
 
```bash
systemctl restart sshd
```
 
Verify:
 
```bash
systemctl status sshd
```
 
Safety: Do not stop SSH when connected remotely unless you have an alternative console or recovery access.
 
# 12. Practical Lab – Create a Test Service
 
Create a simple test service:
 
```bash
cat > /etc/systemd/system/day05-demo.service <<'SERVICE'
[Unit]
Description=Day 5 Linux Training Demo Service
After=network.target
 
[Service]
Type=oneshot
ExecStart=/usr/bin/logger Day 5 systemd demo executed
 
[Install]
WantedBy=multi-user.target
SERVICE
```
 
Reload systemd:
 
```bash
systemctl daemon-reload
```
 
Start the service:
 
```bash
systemctl start day05-demo.service
```
 
Check its status:
 
```bash
systemctl status day05-demo.service
```
 
Check logs:
 
```bash
journalctl -u day05-demo.service
```
 
Note: This is a oneshot service. It runs its command and exits; inactive status after execution is normal.
 
Remove the lab service after completing the exercise:
 
```bash
systemctl disable day05-demo.service
rm -f /etc/systemd/system/day05-demo.service
systemctl daemon-reload
```
 
# 13. Journalctl and Log Troubleshooting
 
View current boot logs:
 
```bash
journalctl -b
```
 
View previous boot logs:
 
```bash
journalctl -b -1
```
 
View errors:
 
```bash
journalctl -p err -b
```
 
View SSH logs:
 
```bash
journalctl -u sshd
```
 
Follow logs live:
 
```bash
journalctl -f
```
 
Show recent logs:
 
```bash
journalctl -n 50
```
 
# 14. Boot Performance Analysis
 
Check total boot time:
 
```bash
systemd-analyze
```
 
Check boot stages:
 
```bash
systemd-analyze time
```
 
Check slow services:
 
```bash
systemd-analyze blame
```
 
View dependency chain:
 
```bash
systemd-analyze critical-chain
```
 
# 15. Troubleshooting
 
| Problem | Command |
|---|---|
| Service failed | systemctl status SERVICE |
| Service not enabled | systemctl is-enabled SERVICE |
| Boot errors | journalctl -b -p err |
| Previous boot errors | journalctl -b -1 -p err |
| Failed units | systemctl --failed |
| Kernel messages | dmesg -T |
| Slow boot | systemd-analyze blame |
| Service logs | journalctl -u SERVICE |
 
# 16. Important Safety Rules
 
- Never disable critical services without checking dependencies.
- Never change default boot target without understanding the impact.
- Keep SSH access available during remote administration.
- Use iDRAC or another console for recovery access.
- Back up configuration before modifying bootloader settings.
- Review logs before restarting production services.
 
# 17. Interview Questions and Answers
 
**Q1. What is the Linux boot process?**
 
BIOS/UEFI, GRUB2, kernel, initramfs, systemd and login.
 
**Q2. What is GRUB2?**
 
GRUB2 is the Linux bootloader that loads the kernel and initramfs.
 
**Q3. What is initramfs?**
 
A temporary root filesystem used during early boot.
 
**Q4. What is systemd?**
 
The system and service manager that runs as PID 1.
 
**Q5. Difference between start and enable?**
 
Start runs a service immediately. Enable configures automatic startup at boot.
 
**Q6. How do you check failed services?**
 
systemctl --failed
 
**Q7. How do you view boot errors?**
 
journalctl -b -p err
 
**Q8. How do you check boot time?**
 
systemd-analyze
 
**Q9. What is graphical.target?**
 
The systemd target for graphical login.
 
**Q10. What is multi-user.target?**
 
The multi-user command-line operating mode.
 
# 18. Practical Completion Checklist
 
- [ ] Identify RHEL version and kernel.
- [ ] Identify PID 1.
- [ ] Check default target.
- [ ] List active targets.
- [ ] Inspect GRUB configuration.
- [ ] Inspect initramfs.
- [ ] Check SSH service.
- [ ] Create and execute demo service.
- [ ] Inspect journal logs.
- [ ] Analyze boot time.
- [ ] Remove demo service.
- [ ] Save actual lab screenshots.
- [ ] Update GitHub documentation.
 
# 19. Learning Outcomes
 
After this lesson, the learner should understand:
 
- Linux boot sequence.
- BIOS and UEFI fundamentals.
- GRUB2 and kernel.
- initramfs.
- systemd architecture.
- Service management.
- systemd targets.
- Journal logging.
- Boot troubleshooting.
 
# 20. Day 5 Status
 
Theory documentation: Prepared.
 
Practical exercises: Pending verification.
 
GitHub publication: Pending final practical verification.

## Additional systemd Practical Commands
 
### Service Management
- `systemctl list-units --type=service --state=running`
- `systemctl list-unit-files --type=service`
- `systemctl list-dependencies multi-user.target`
- `systemctl show sshd -p ActiveState -p SubState -p UnitFileState`
 
### Systemd Configuration
- `systemctl cat sshd`
- `systemctl show sshd`
- `systemctl status systemd-journald --no-pager`
 
### Failed Services
- `systemctl --failed`
- `systemctl list-units --state=failed`
 
### Boot History and Logs
- `journalctl --list-boots`
- `journalctl -b 0 -p warning --no-pager`
- `journalctl -u sshd -b --no-pager`

## Practical Lab Completed
 
- [x] Verified Linux boot information.
- [x] Identified systemd as PID 1.
- [x] Checked default and active targets.
- [x] Inspected SSH service status.
- [x] Analysed boot performance.
- [x] Reviewed journal logs and boot history.
- [x] Checked failed services and dependencies.
- [x] Created and tested a temporary systemd oneshot service.
- [x] Removed the temporary demo service.
 
## Screenshot Status
 
Screenshots skipped. Command outputs and Mermaid diagrams are used for documentation.

