# Phase 4 - Enterprise RHEL 8.10 OS Hardening and Security
 
## 1. Objective
 
Establish a secure operating system baseline using
least privilege, access control, firewall protection,
SELinux, SSH security and audit logging.
 
## 2. Security Workflow
 
```mermaid
flowchart TD
    A["Review Security Baseline"] --> B["Inspect Existing Configuration"]
    B --> C["SELinux Verification"]
    C --> D["SSH Hardening"]
    D --> E["Firewall Policy"]
    E --> F["User and Sudo Controls"]
    F --> G["Service Minimization"]
    G --> H["Audit Logging"]
    H --> I["Security Validation"]
```
 
## 3. Security Baseline Assessment
 
Inspect current security state:
 
```bash
getenforce
sestatus
systemctl status firewalld
systemctl status sshd
systemctl status auditd
ss -tulpn
```
 
Document:
- SELinux mode
- Firewall state
- SSH configuration
- Listening network ports
- Audit service state
- Administrative accounts
 
## 4. SELinux Security
 
SELinux modes:
 
| Mode | Description |
|---|---|
| Enforcing | Policy is enforced |
| Permissive | Violations logged but not blocked |
| Disabled | SELinux disabled |
 
Check:
 
```bash
getenforce
sestatus
cat /etc/selinux/config
```
 
Expected production state:
 
```text
Enforcing
```
 
Set enforcing temporarily:
 
```bash
setenforce 1
```
 
Persistent configuration:
 
```bash
vi /etc/selinux/config
```
 
Set:
 
```text
SELINUX=enforcing
```
 
Persistent changes require careful planning.
SELinux disabled-to-enforcing transitions may require
policy preparation and relabeling.
 
Inspect denials:
 
```bash
ausearch -m AVC -ts recent
journalctl -t setroubleshoot
```
 
Never disable SELinux simply to bypass an application issue.
 
## 5. SSH Hardening
 
Inspect current SSH settings:
 
```bash
sshd -T | grep -E 'permitrootlogin|passwordauthentication|pubkeyauthentication'
```
 
Review configuration:
 
```bash
vi /etc/ssh/sshd_config
```
 
Example security settings:
 
```text
PermitRootLogin no
PubkeyAuthentication yes
PasswordAuthentication no
```
 
Important:
- Confirm working key-based access first.
- Keep an existing administrative session open.
- Test an alternative console or recovery path.
- Validate SSH configuration before reload.
 
Syntax check:
 
```bash
sshd -t
```
 
After approved changes:
 
```bash
systemctl reload sshd
```
 
Test a new SSH session before closing the existing session.
 
## 6. Firewall Management
 
Inspect firewall:
 
```bash
systemctl status firewalld
firewall-cmd --state
firewall-cmd --get-active-zones
firewall-cmd --list-all
```
 
Inspect listening ports:
 
```bash
ss -tulpn
```
 
Example: allow SSH in the appropriate zone:
 
```bash
firewall-cmd --permanent --add-service=ssh
firewall-cmd --reload
```
 
Example: inspect an approved custom port:
 
```bash
firewall-cmd --query-port=PORT/tcp
```
 
Replace PORT with a verified application port.
 
Before allowing FTP, VNC or NoMachine:
- Confirm whether the service is required.
- Confirm the exact ports and protocols.
- Restrict access to approved source networks.
- Check application and security requirements.
 
Never flush production firewall rules blindly.
 
## 7. User and Password Policy
 
Inspect accounts:
 
```bash
getent passwd
getent group
awk -F: '$3 == 0 {print $1}' /etc/passwd
```
 
Inspect password aging:
 
```bash
chage -l USERNAME
```
 
Example policy for an approved account:
 
```bash
chage -M 90 -W 14 USERNAME
```
 
Replace USERNAME with an approved account.
 
Review password quality configuration:
 
```bash
grep -v '^[[:space:]]*#' /etc/security/pwquality.conf
```
 
Do not lock or modify existing production accounts
without authorization and an access recovery plan.
 
## 8. Sudo Least-Privilege Management
 
Inspect privileges:
 
```bash
sudo -l
visudo -c
ls -l /etc/sudoers.d/
```
 
Create an approved restricted policy:
 
```bash
visudo -f /etc/sudoers.d/approved-admin
```
 
Example:
 
```text
approvedadmin ALL=(root) /usr/bin/systemctl status sshd
```
 
Validate:
 
```bash
visudo -c
```
 
Avoid granting unrestricted sudo access unless explicitly approved.
 
## 9. Disable Unnecessary Services
 
Inspect services:
 
```bash
systemctl list-unit-files --type=service
systemctl --type=service --state=running
```
 
Check individual services:
 
```bash
systemctl status cups
systemctl status avahi-daemon
systemctl status bluetooth
systemctl status rpcbind
```
 
Only disable a service after confirming it is not needed:
 
```bash
systemctl disable --now SERVICE_NAME
```
 
Replace SERVICE_NAME with a reviewed service.
 
Do not disable network, storage, monitoring,
authentication or application dependencies blindly.
 
## 10. Auditd Configuration
 
Check service:
 
```bash
systemctl status auditd
auditctl -s
```
 
Enable the service where supported and approved:
 
```bash
systemctl enable auditd
```
 
Inspect audit rules:
 
```bash
auditctl -l
ls -l /etc/audit/rules.d/
```
 
Inspect recent events:
 
```bash
ausearch -ts recent
aureport
```
 
Example audit rule file:
 
```bash
vi /etc/audit/rules.d/99-admin-access.rules
```
 
Example rule:
 
```text
-w /etc/sudoers -p wa -k sudo_changes
```
 
Validate and load rules using the approved auditd
management procedure.
 
## 11. Security Verification
 
```bash
getenforce
sestatus
sshd -t
sshd -T | grep permitrootlogin
firewall-cmd --state
firewall-cmd --list-all
visudo -c
auditctl -s
ss -tulpn
```
 
## 12. Troubleshooting
 
| Problem | Investigation |
|---|---|
| SSH login failure | journalctl -u sshd |
| SSH syntax error | sshd -t |
| Application blocked | ausearch -m AVC |
| Firewall connection failure | firewall-cmd --list-all |
| Permission denied | namei -l PATH |
| Audit service issue | systemctl status auditd |
| Unexpected open port | ss -tulpn |
 
## 13. Security Best Practices
 
- Use SELinux enforcing mode.
- Apply least-privilege access.
- Use SSH keys where appropriate.
- Restrict network exposure.
- Maintain audit logs.
- Review privileged accounts regularly.
- Apply approved security updates.
- Maintain console and recovery access.
- Document changes and rollback procedures.
 
## 14. Interview Questions
 
1. What is SELinux?
2. What is the difference between enforcing and permissive?
3. What is the purpose of sshd_config?
4. What is the difference between runtime and permanent firewall rules?
5. What is least privilege?
6. What is sudoers?
7. What does auditd do?
8. How do you identify listening ports?
9. Why should root SSH login be restricted?
10. Why should unused services be reviewed?
 
## 15. Completion Checklist
 
- [ ] Security baseline inspected
- [ ] SELinux state verified
- [ ] SSH settings reviewed
- [ ] Firewall rules reviewed
- [ ] User and password policies reviewed
- [ ] Sudo privileges reviewed
- [ ] Unnecessary services assessed
- [ ] Auditd reviewed
- [ ] Listening ports reviewed
- [ ] Recovery access verified
 
## 16. Completion Criteria
 
Phase 4 is complete when security controls are reviewed,
approved, applied where required, and independently validated.
