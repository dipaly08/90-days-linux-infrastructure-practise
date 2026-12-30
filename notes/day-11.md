Day 11 — SSH Administration & Secure Remote Access
1. Learning Objectives
Understand SSH architecture.
Understand SSH client and server components.
Configure password and public-key authentication.
Generate and manage SSH keys.
Understand authorized_keys and known_hosts.
Learn SSH server hardening.
Understand SCP and SFTP.
Troubleshoot SSH connectivity and authentication failures.
Understand SSH port forwarding and client configuration.
2. SSH Architecture
SSH provides encrypted remote communication between Linux systems.
Components:
ssh: SSH client
sshd: SSH server daemon
ssh-keygen: Key-generation utility
ssh-copy-id: Public-key deployment
scp: Secure file copy
sftp: Secure file transfer
3. Authentication Methods
Password Authentication
Uses a user account password.
Public-Key Authentication
Uses a private and public key pair.
Private key remains on the client.
Public key is installed on the server.
Server verifies authentication using authorized_keys.
4. SSH Key Management
Generate Ed25519 key:
ssh-keygen -t ed25519
Inspect fingerprint:
ssh-keygen -lf key.pub
Important permissions:
PathPermission~/.ssh700Private key600Public key644authorized_keys600
5. SSH Server Configuration
Main configuration:
/etc/ssh/sshd_config
Important parameters:
PermitRootLogin
PasswordAuthentication
PubkeyAuthentication
PermitEmptyPasswords
MaxAuthTries
LoginGraceTime
AllowUsers
AllowGroups
Validation:
sshd -t
Effective configuration:
sshd -T
6. SCP and SFTP
SCP supports secure file copying.
SFTP supports interactive file transfer and remote file management.
Use SHA-256 checksums to verify transferred files.
7. SSH Client Configuration
Client configuration:
~/.ssh/config
Supports:
Host aliases
IdentityFile
Port
User
Connection multiplexing
8. SSH Port Forwarding
Local forwarding: -L
Remote forwarding: -R
Dynamic forwarding: -D
Only use authorized tunnels.
9. SSH Troubleshooting
Check network connectivity.
Check SSH service status.
Check listening port.
Validate SSH configuration.
Inspect effective configuration.
Check user and authentication method.
Check key ownership and permissions.
Check SELinux labels.
Review authentication logs.
Verify the corrective action.
10. Important Commands
CommandPurposesystemctl status sshdService statussshd -tConfiguration validationsshd -TEffective configurationssh-keygenGenerate keysssh-copy-idDeploy public keyssh -vClient troubleshootingscpSecure copysftpSecure file transferjournalctl -u sshdService logsssh-keygen -lfKey fingerprint
11. Security Best Practices
Protect private keys with passphrases.
Restrict direct root SSH login.
Use individual administrator accounts.
Apply least-privilege sudo permissions.
Restrict permitted SSH users where appropriate.
Verify host keys.
Keep OpenSSH updated.
Maintain recovery access before configuration changes.
Monitor authentication logs.
Never publish real infrastructure credentials or addresses.
12. Enterprise Interview Preparation
Review SSH architecture, key authentication, hardening, SCP/SFTP, troubleshooting, port forwarding and secure administrator access.
13. Practical Verification
Document the results of SSH service, configuration, key, logging and authentication checks.
14. Conclusion
SSH is an essential component of secure Linux infrastructure administration. Secure configuration, key management, access control and systematic troubleshooting are fundamental enterprise engineering skills.
