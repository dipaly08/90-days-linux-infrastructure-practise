# Enterprise Linux Administration Automation Toolkit
 
## Project Overview
 
This project demonstrates Bash shell scripting for Linux
system administration and infrastructure automation.
 
## Technologies
 
- Bash Shell
- Red Hat Enterprise Linux
- Linux Core Utilities
- System Monitoring Commands
 
## Features
 
1. System information collection
2. User existence verification
3. Disk usage monitoring
4. Memory usage monitoring
5. System uptime monitoring
6. Bash functions and arrays
7. For, while and until loops
8. Break and continue
9. Input validation
10. Error handling and exit codes
11. Logging and output redirection
 
## Execution
 
```bash
chmod 750 linux_admin_toolkit.sh
./linux_admin_toolkit.sh RHEL-SERVER01 root
```
 
## Verification
 
```bash
bash -n linux_admin_toolkit.sh
echo $?
```
 
## Security
 
- No root password is stored.
- No destructive commands are executed.
- The script performs local read-only system checks.
- Input is validated before processing.
