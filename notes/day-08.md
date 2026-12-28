# Day 08 — Linux System Logs & Troubleshooting
 
## 1. Learning Objectives
 
- Understand Linux logging architecture.
- Administer systemd journal.
- Investigate rsyslog.
- Understand log rotation.
- Investigate boot and kernel messages.
- Troubleshoot failed services.
- Investigate enterprise infrastructure incidents.
 
## 2. Linux Logging Architecture
 
Linux generates logs from:
- Kernel
- Systemd services
- Applications
- Authentication services
- Hardware and storage subsystems
 
Main components:
- systemd-journald
- rsyslog
- journalctl
- /var/log
- logrotate
 
## 3. Log Directory
 
```bash
ls -lah /var/log
find /var/log -maxdepth 1 -type f
df -h /var
du -sh /var/log
```
 
Common log files:
- /var/log/messages
- /var/log/secure
- /var/log/cron
- /var/log/boot.log
- /var/log/audit/audit.log
 
Availability depends on configuration.
 
## 4. Journal Administration
 
```bash
systemctl status systemd-journald
journalctl
journalctl -n 20
journalctl -b
journalctl -b -1
journalctl -p err -b
journalctl -u sshd
journalctl -f
journalctl --disk-usage
journalctl --list-boots
```
 
## 5. Logging Priorities
 
| Priority | Description |
|---|---|
| 0 | Emergency |
| 1 | Alert |
| 2 | Critical |
| 3 | Error |
| 4 | Warning |
| 5 | Notice |
| 6 | Informational |
| 7 | Debug |
 
## 6. Rsyslog Administration
 
```bash
systemctl status rsyslog
rpm -q rsyslog
cat /etc/rsyslog.conf
ls -lah /etc/rsyslog.d/
rsyslogd -N1
```
 
Send a test message:
 
```bash
logger -p user.notice "DAY8_LINUX_LOGGING_TEST"
journalctl -t logger --since "5 minutes ago"
```
 
## 7. Log Rotation
 
```bash
rpm -q logrotate
cat /etc/logrotate.conf
ls -lah /etc/logrotate.d/
logrotate -d /etc/logrotate.conf
```
 
Debug mode does not perform rotation.
 
## 8. Boot and Kernel Troubleshooting
 
```bash
journalctl --list-boots
journalctl -b
journalctl -b -p err
journalctl -k -b
dmesg -T
dmesg --level=warn,err
```
 
## 9. Persistent Journaling
 
Configuration file:
 
/etc/systemd/journald.conf
 
Example:
 
```ini
[Journal]
Storage=persistent
SystemMaxUse=500M
```
 
Enable directory and initialize journal storage:
 
```bash
mkdir -p /var/log/journal
systemd-tmpfiles --create --prefix /var/log/journal
systemctl restart systemd-journald
journalctl --disk-usage
```
 
## 10. Service Troubleshooting
 
```bash
systemctl --failed
systemctl status sshd
journalctl -u sshd -b -n 50
journalctl -xeu sshd
systemctl cat sshd
systemctl show sshd
```
 
## 11. Enterprise Incident Workflow
 
1. Identify incident and impact.
2. Check service status.
3. Collect journal logs.
4. Inspect kernel and application errors.
5. Check storage and resource utilization.
6. Identify root cause.
7. Apply approved corrective action.
8. Verify recovery.
9. Document incident and prevention measures.
 
## 12. Important Commands Reference
 
| Requirement | Command |
|---|---|
| Recent logs | journalctl -n 50 |
| Current boot | journalctl -b |
| Error messages | journalctl -p err |
| Service logs | journalctl -u SERVICE |
| Kernel logs | journalctl -k |
| Follow logs | journalctl -f |
| Failed units | systemctl --failed |
| Journal size | journalctl --disk-usage |
| Disk usage | df -h |
| Log directory size | du -sh /var/log |
| Log configuration test | rsyslogd -N1 |
 
## 13. Interview Questions and Answers
 
**Q1. What is systemd-journald?**
 
A: It collects and stores system and service log messages in the systemd journal.
 
**Q2. What is journalctl?**
 
A: A command-line utility for querying and displaying journal logs.
 
**Q3. What is rsyslog?**
 
A: A logging service that processes, stores and forwards log messages.
 
**Q4. What is logrotate?**
 
A: A utility that manages log rotation, compression and retention.
 
**Q5. How do you check logs from the previous boot?**
 
A: journalctl -b -1, if previous boot logs are retained.
 
**Q6. How do you check service-specific errors?**
 
A: journalctl -u service-name.
 
**Q7. How do you check kernel errors?**
 
A: journalctl -k -p err -b.
 
**Q8. How do you check failed services?**
 
A: systemctl --failed.
 
**Q9. How do you check journal disk consumption?**
 
A: journalctl --disk-usage.
 
**Q10. What is persistent journaling?**
 
A: It stores journal data on persistent storage so logs can survive reboot.
 
**Q11. How do you investigate a full /var filesystem?**
 
A: Use df, du, journalctl --disk-usage and inspect log rotation.
 
**Q12. Why should production logs not be deleted blindly?**
 
A: It can destroy forensic evidence, interrupt application logging and violate retention requirements.
 
## 14. Operational Security
 
- Restrict access to sensitive logs.
- Never publish production logs on public GitHub.
- Avoid exposing usernames, IP addresses and internal hostnames.
- Protect audit records from unauthorized modification.
- Follow approved retention policies.
- Validate configuration before restarting logging services.
