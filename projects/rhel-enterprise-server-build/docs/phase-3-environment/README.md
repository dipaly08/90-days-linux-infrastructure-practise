# Phase 3 - Enterprise RHEL 8.10 OS Environment Configuration
 
## 1. Objective
 
Prepare a standardized enterprise Linux environment after
operating system installation and repository configuration.
 
## 2. Configuration Workflow
 
```mermaid
flowchart TD
    A["Installed RHEL 8.10"] --> B["Install Approved Utilities"]
    B --> C["Configure Time Synchronization"]
    C --> D["Create Directory Structure"]
    D --> E["Configure Ownership and Permissions"]
    E --> F["Configure Environment Variables"]
    F --> G["Configure Hostname Resolution"]
    G --> H["Verify Network and DNS"]
    H --> I["Post-Configuration Validation"]
```
 
## 3. Essential System Utilities
 
Common administrative utilities:
 
| Package | Purpose |
|---|---|
| vim | Text editor |
| wget | Download files |
| curl | HTTP and API testing |
| net-tools | Legacy network commands |
| bind-utils | DNS utilities |
| lsof | Open file inspection |
| rsync | File synchronization |
| tar | Archive management |
| chrony | Time synchronization |
| bash-completion | Shell completion |
 
Inspect installed packages:
 
```bash
rpm -qa | sort
dnf list installed
```
 
Install only approved packages when required:
 
```bash
dnf install -y vim wget curl bind-utils lsof rsync tar bash-completion
```
 
## 4. Time Synchronization - Chrony
 
### Check service status
 
```bash
systemctl status chronyd
systemctl is-enabled chronyd
```
 
### Enable and start service
 
```bash
systemctl enable --now chronyd
```
 
### Check synchronization
 
```bash
chronyc tracking
chronyc sources -v
timedatectl
```
 
### Configuration file
 
```bash
vi /etc/chrony.conf
```
 
Example configuration:
 
```conf
server time.example.local iburst
```
 
Use only an approved organizational or trusted NTP server.
Do not replace existing configuration without reviewing it.
 
Restart after an approved configuration change:
 
```bash
systemctl restart chronyd
```
 
## 5. Enterprise Directory Structure
 
Proposed directory layout:
 
| Directory | Purpose |
|---|---|
| /eda | EDA applications and tools |
| /data | Project and application data |
| /backup | Backup storage |
| /opt | Optional application software |
| /srv | Service-related data |
| /var/log | System and application logs |
 
Inspect current filesystem:
 
```bash
lsblk -f
df -hT
findmnt
```
 
Create directories if approved:
 
```bash
mkdir -p /eda /data /backup
mkdir -p /opt/application
```
 
## 6. Ownership and Permissions
 
Example dedicated group and account:
 
```bash
groupadd eda_users
useradd -m eda_admin
usermod -aG eda_users eda_admin
```
 
Set directory ownership:
 
```bash
chown root:eda_users /eda
chmod 2770 /eda
```
 
Verify:
 
```bash
ls -ld /eda
id eda_admin
```
 
The SGID bit helps newly created files and directories
inherit the parent directory's group.
 
Do not change ownership of existing production data
without an approved access design.
 
## 7. Environment Variables
 
### View current variables
 
```bash
env
printenv
echo "$PATH"
```
 
### Temporary variable
 
```bash
export APP_HOME=/opt/application
echo "$APP_HOME"
```
 
### Persistent user variable
 
Example:
 
```bash
vi ~/.bashrc
```
 
Add:
 
```bash
export APP_HOME=/opt/application
```
 
Load and verify:
 
```bash
source ~/.bashrc
echo "$APP_HOME"
```
 
### System-wide variable
 
Create an approved configuration file:
 
```bash
vi /etc/profile.d/application.sh
```
 
Example:
 
```bash
export APP_HOME=/opt/application
```
 
Protect and verify:
 
```bash
chmod 644 /etc/profile.d/application.sh
bash -lc 'echo "$APP_HOME"'
```
 
Do not place passwords, tokens, or private keys in environment files.
 
## 8. Hostname and Name Resolution
 
Check hostname:
 
```bash
hostnamectl
hostname -f
```
 
Inspect local host mappings:
 
```bash
cat /etc/hosts
```
 
Example documentation-only entry:
 
```text
192.0.2.10 linux-server01.example.local linux-server01
```
 
Add only approved IP-to-hostname mappings.
Do not publish internal DNS records or actual server addresses.
 
## 9. DNS Verification
 
Useful commands:
 
```bash
cat /etc/resolv.conf
getent hosts example.com
```
 
If bind-utils is installed:
 
```bash
dig example.com
nslookup example.com
```
 
Inspect NetworkManager:
 
```bash
nmcli device status
nmcli connection show
```
 
## 10. System Configuration Validation
 
```bash
hostnamectl
timedatectl
chronyc tracking
systemctl is-active chronyd
df -hT
findmnt
ls -ld /eda /data /backup
env | sort
getent hosts example.com
```
 
## 11. Troubleshooting
 
| Problem | Investigation |
|---|---|
| Time not synchronized | chronyc tracking |
| Chrony inactive | systemctl status chronyd |
| DNS failure | getent hosts; dig |
| Directory permission denied | ls -ld; namei -l |
| Variable not loaded | source ~/.bashrc |
| Wrong hostname | hostnamectl |
| Directory on wrong filesystem | findmnt |
 
## 12. Operational Security
 
- Use approved NTP servers.
- Use least-privilege directory permissions.
- Keep environment files free of secrets.
- Do not overwrite existing host mappings blindly.
- Preserve application ownership requirements.
- Document every production configuration change.
 
## 13. Interview Questions
 
1. What is Chrony?
2. What is the difference between NTP and Chrony?
3. What is the purpose of /etc/hosts?
4. What is the difference between .bashrc and /etc/profile?
5. What does PATH do?
6. What is SGID on a directory?
7. How do you troubleshoot DNS resolution?
8. How do you verify time synchronization?
 
## 14. Completion Checklist
 
- [ ] Utility requirements reviewed
- [ ] Chrony status verified
- [ ] NTP configuration reviewed
- [ ] Directory structure documented
- [ ] Ownership and permissions verified
- [ ] Environment variables tested
- [ ] Hostname reviewed
- [ ] Host mappings reviewed
- [ ] DNS resolution tested
- [ ] Configuration validation completed
 
## 15. Completion Criteria
 
Phase 3 is complete when the required OS environment,
time synchronization, directory layout, permissions,
and name resolution are validated.
