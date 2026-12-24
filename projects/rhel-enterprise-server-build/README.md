# Enterprise RHEL 8.10 Server Build and Deployment
 
## Project Overview
 
This project documents a structured enterprise Linux server
deployment using Red Hat Enterprise Linux 8.10.
 
It covers planning, hardware verification, operating system
installation, repository configuration, environment setup,
security hardening, storage management and validation.
 
All examples are sanitized and use generic values.
 
## Deployment Scope
 
| Phase | Area | Status |
|---|---|---|
| 0 | Pre-Deployment Planning | Documentation pending |
| 1 | OS Installation | Documentation pending |
| 2 | Repository and Packages | Documentation pending |
| 3 | OS Environment Configuration | Documentation pending |
| 4 | OS Hardening and Security | Documentation pending |
| 5 | Storage and Filesystem Setup | Documentation pending |
 
## Architecture
 
See [Deployment Workflow](diagrams/deployment-workflow.md).
 
## Project Structure
 
- docs/: Detailed phase-by-phase runbooks
- diagrams/: Mermaid architecture and workflows
- configs/: Sanitized configuration examples
- scripts/: Reusable validation and inspection scripts
- examples/: Generic command examples
- logs/: Sample sanitized outputs
 
## Safety Principles
 
- Verify hardware and disk identity before storage operations.
- Never execute destructive partitioning or formatting commands
  without approval and a verified backup.
- Do not expose credentials, subscription details or internal IPs.
- Keep SELinux enforcing unless an approved exception exists.
- Validate firewall and SSH access before applying changes.
- RAID is not a substitute for backup.
 
## Target Platform
 
- Operating System: RHEL 8.10
- Platform: Generic enterprise server
- Storage: Hardware RAID and LVM
- Network: Static IPv4 configuration
- Security: SELinux, firewalld, SSH and auditd
 
## Disclaimer
 
This is a generic educational and professional portfolio project.
Actual production implementation must follow hardware vendor
guidance, organizational change approval and security policies.
