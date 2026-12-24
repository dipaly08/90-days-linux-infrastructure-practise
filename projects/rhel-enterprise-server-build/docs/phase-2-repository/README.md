# Phase 2 - RHEL 8.10 Repository and Package Management
 
## 1. Objective
 
Configure and maintain reliable online and offline package
repositories for an enterprise RHEL 8.10 server.
 
## 2. Repository Workflow
 
```mermaid
flowchart TD
    A["RHEL 8.10 Installed"] --> B["Identify Repository Method"]
    B --> C["Online Subscription"]
    B --> D["Offline ISO Repository"]
    C --> E["Register System"]
    E --> F["Enable Approved Repositories"]
    D --> G["Mount Installation ISO"]
    G --> H["Configure BaseOS and AppStream"]
    F --> I["Verify DNF Repositories"]
    H --> I
    I --> J["Install and Validate Packages"]
```
 
## 3. Repository Concepts
 
| Component | Purpose |
|---|---|
| BaseOS | Core operating system packages |
| AppStream | Applications, modules and additional packages |
| DNF | Package management tool |
| RPM | Red Hat package format |
| subscription-manager | Subscription registration and repository access |
| repodata | Repository metadata |
 
## 4. Inspect Existing Repository Configuration
 
```bash
cat /etc/redhat-release
dnf repolist
dnf repolist --all
ls -l /etc/yum.repos.d/
```
 
Inspect subscription status:
 
```bash
subscription-manager status
subscription-manager identity
```
 
Some commands require an authorized registered system.
 
## 5. Online Repository Configuration
 
Prerequisites:
- Valid Red Hat account or approved activation method.
- Subscription entitlement or organization-managed access.
- Network and DNS connectivity.
 
Registration example:
 
```bash
subscription-manager register
```
 
Use the approved authentication method when prompted.
Never put passwords or activation keys in scripts or GitHub.
 
Check status:
 
```bash
subscription-manager status
subscription-manager identity
```
 
List available repositories:
 
```bash
subscription-manager repos --list
```
 
Enable only repositories approved for the system:
 
```bash
subscription-manager repos \
  --enable=<approved-baseos-repository-id> \
  --enable=<approved-appstream-repository-id>
```
 
Verify:
 
```bash
dnf clean all
dnf makecache
dnf repolist
```
 
Repository IDs depend on architecture, release and entitlement.
Do not copy repository IDs blindly from another server.
 
## 6. Offline ISO Repository Configuration
 
### Step 1: Identify the installation media
 
```bash
lsblk -f
blkid
```
 
Confirm the correct ISO device or image before mounting.
 
### Step 2: Create a mount point
 
```bash
mkdir -p /mnt/rhel8
```
 
### Step 3: Mount installation media
 
For a verified optical device:
 
```bash
mount -o ro /dev/sr0 /mnt/rhel8
```
 
For an ISO image file:
 
```bash
mount -o loop,ro /path/to/rhel-8.10.iso /mnt/rhel8
```
 
Replace the example device or ISO path with the verified source.
 
### Step 4: Verify repository metadata
 
```bash
ls /mnt/rhel8/BaseOS/repodata/repomd.xml
ls /mnt/rhel8/AppStream/repodata/repomd.xml
```
 
Both metadata files should exist.
 
### Step 5: Configure local repository
 
Create the repository file:
 
```bash
vi /etc/yum.repos.d/rhel8-offline.repo
```
 
Example content:
 
```ini
[BaseOS]
name=RHEL 8.10 BaseOS Offline
baseurl=file:///mnt/rhel8/BaseOS/
enabled=1
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-redhat-release
 
[AppStream]
name=RHEL 8.10 AppStream Offline
baseurl=file:///mnt/rhel8/AppStream/
enabled=1
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-redhat-release
```
 
Verify that the configured GPG key exists:
 
```bash
ls -l /etc/pki/rpm-gpg/
```
 
Do not disable GPG verification as a routine workaround.
 
### Step 6: Refresh repository metadata
 
```bash
dnf clean all
dnf makecache
dnf repolist
```
 
### Step 7: Test package availability
 
```bash
dnf list available
dnf info bash
```
 
## 7. DNF Package Management
 
| Task | Command |
|---|---|
| Install | dnf install PACKAGE |
| Remove | dnf remove PACKAGE |
| Update | dnf update |
| Search | dnf search KEYWORD |
| Package details | dnf info PACKAGE |
| List installed | dnf list installed |
| Package owner | dnf provides PATH |
| Transaction history | dnf history |
| Clear metadata | dnf clean all |
| Build cache | dnf makecache |
 
Examples:
 
```bash
dnf search vim
dnf info bash
rpm -q bash
rpm -qa | wc -l
```
 
Install or update production packages only after change approval.
 
## 8. Repository Troubleshooting
 
| Problem | Investigation |
|---|---|
| No repositories | dnf repolist --all |
| Subscription failure | subscription-manager status |
| DNS issue | getent hosts cdn.redhat.com |
| Network issue | ip route; ping approved gateway |
| Missing repomd.xml | Check baseurl and mount |
| GPG error | Verify repository signing key |
| Cache problem | dnf clean all; dnf makecache |
| Package unavailable | Check enabled repositories |
 
Useful commands:
 
```bash
dnf repolist -v
dnf history
journalctl -u rhsmcertd
```
 
## 9. Offline Repository Persistence
 
A temporary mount will not necessarily survive a reboot.
For a permanent ISO-backed repository, use an approved persistent
storage location and mount configuration.
 
Verify the source and mount before changing /etc/fstab.
Test any fstab change with:
 
```bash
findmnt --verify
```
 
For removable virtual media, remember that the media may not
be connected after a reboot.
 
## 10. Security and Operational Rules
 
- Use trusted RHEL installation media.
- Verify ISO checksums.
- Keep GPG signature checking enabled.
- Enable only approved repositories.
- Never publish subscription credentials.
- Do not mix incompatible RHEL major-version repositories.
- Review package changes before production updates.
- Keep an independent recovery plan.
 
## 11. Interview Questions
 
1. What is the difference between BaseOS and AppStream?
2. What is the difference between RPM and DNF?
3. What does repodata contain?
4. How does subscription-manager work?
5. How do you configure an offline RHEL repository?
6. Why is GPG verification important?
7. What is the purpose of dnf makecache?
8. How do you troubleshoot a missing package?
 
## 12. Completion Checklist
 
- [ ] Repository configuration inspected
- [ ] Subscription status reviewed, if applicable
- [ ] Online repository method documented
- [ ] Offline ISO repository method documented
- [ ] BaseOS metadata verified
- [ ] AppStream metadata verified
- [ ] DNF commands documented
- [ ] Package availability tested
- [ ] GPG verification reviewed
- [ ] Repository troubleshooting documented
