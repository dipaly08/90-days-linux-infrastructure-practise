# Day 10 – Firewall Administration and Network Security
 
## 1. Learning Objectives
 
By the end of this class, understand:
 
- Linux firewall architecture.
- firewalld administration.
- Firewall zones and interfaces.
- Services and port management.
- Runtime and permanent configurations.
- Rich rules and source-based filtering.
- Firewall logging and monitoring.
- Network security best practices.
- Firewall troubleshooting.
 
## 2. Firewall Fundamentals
 
A firewall controls incoming and outgoing network traffic based on security rules.
 
### Main firewall components
 
| Component | Purpose |
|---|---|
| firewalld | Dynamic firewall management |
| firewall-cmd | Command-line administration |
| nftables | Modern Linux packet filtering framework |
| iptables | Traditional packet filtering interface |
| Zones | Define network trust levels |
| Services | Predefined firewall service rules |
| Rich rules | Advanced firewall filtering |
 
### Firewall architecture
 
```mermaid
flowchart TD
    A["Incoming Network Traffic"] --> B["Network Interface"]
    B --> C["firewalld"]
    C --> D["Firewall Zone"]
    D --> E{"Firewall Rules"}
    E -->|"Allowed"| F["Accept Traffic"]
    E -->|"Not Allowed"| G["Reject or Drop"]
    F --> H["Application / Server"]
```
 
## 3. Check Firewall Status
 
```bash
systemctl status firewalld
systemctl is-enabled firewalld
firewall-cmd --state
firewall-cmd --version
```
 
Start and enable:
 
```bash
systemctl start firewalld
systemctl enable firewalld
```
 
Restart:
 
```bash
systemctl restart firewalld
```
 
## 4. Firewall Zones
 
Zones define different trust levels for network connections.
 
| Zone | Description |
|---|---|
| drop | Drop incoming packets |
| block | Reject incoming connections |
| public | Public/untrusted networks |
| external | External network interfaces |
| dmz | Demilitarized zone |
| work | Workstation networks |
| home | Home networks |
| internal | Internal trusted networks |
| trusted | Trust all network connections |
 
Check zones:
 
```bash
firewall-cmd --get-zones
firewall-cmd --get-default-zone
firewall-cmd --get-active-zones
```
 
Set default zone:
 
```bash
firewall-cmd --set-default-zone=public
```
 
Check zone configuration:
 
```bash
firewall-cmd --list-all
firewall-cmd --zone=public --list-all
```
 
## 5. Runtime and Permanent Configuration
 
Runtime configuration applies immediately but does not survive a firewall reload.
 
Permanent configuration survives reloads.
 
Example:
 
```bash
firewall-cmd --add-service=http
firewall-cmd --permanent --add-service=http
```
 
Reload configuration:
 
```bash
firewall-cmd --reload
```
 
Verify:
 
```bash
firewall-cmd --list-services
firewall-cmd --permanent --list-services
```
 
Important:
Always verify permanent and runtime configurations separately.
 
## 6. Service Management
 
List available services:
 
```bash
firewall-cmd --get-services
```
 
Allow HTTP:
 
```bash
firewall-cmd --permanent --add-service=http
firewall-cmd --reload
```
 
Allow HTTPS:
 
```bash
firewall-cmd --permanent --add-service=https
firewall-cmd --reload
```
 
Allow SSH:
 
```bash
firewall-cmd --permanent --add-service=ssh
firewall-cmd --reload
```
 
Remove HTTP:
 
```bash
firewall-cmd --permanent --remove-service=http
firewall-cmd --reload
```
 
Verify:
 
```bash
firewall-cmd --list-services
```
 
## 7. Port Management
 
Check allowed ports:
 
```bash
firewall-cmd --list-ports
```
 
Allow TCP port 8080:
 
```bash
firewall-cmd --permanent --add-port=8080/tcp
firewall-cmd --reload
```
 
Allow UDP port 514:
 
```bash
firewall-cmd --permanent --add-port=514/udp
firewall-cmd --reload
```
 
Remove port:
 
```bash
firewall-cmd --permanent --remove-port=8080/tcp
firewall-cmd --reload
```
 
Verify:
 
```bash
firewall-cmd --list-all
```
 
## 8. Interface and Zone Assignment
 
Check network interfaces:
 
```bash
ip -br addr
nmcli device status
```
 
Check active zones:
 
```bash
firewall-cmd --get-active-zones
```
 
Assign an interface to a zone:
 
```bash
firewall-cmd --permanent \
  --zone=public \
  --change-interface=ens192
 
firewall-cmd --reload
```
 
Verify:
 
```bash
firewall-cmd --get-active-zones
```
 
Use the actual interface name from your server.
 
## 9. Rich Rules
 
Rich rules allow advanced filtering based on source addresses, ports and protocols.
 
Allow SSH from a trusted source:
 
```bash
firewall-cmd --permanent \
  --add-rich-rule='rule family="ipv4" source address="192.168.10.50/32" service name="ssh" accept'
 
firewall-cmd --reload
```
 
Verify:
 
```bash
firewall-cmd --list-rich-rules
```
 
Remove the rule:
 
```bash
firewall-cmd --permanent \
  --remove-rich-rule='rule family="ipv4" source address="192.168.10.50/32" service name="ssh" accept'
 
firewall-cmd --reload
```
 
Note: An allow rule does not automatically restrict other sources. Build an appropriate zone policy before using source-specific access restrictions.
 
## 10. Source-Based Zone Assignment
 
Assign a trusted subnet to an internal zone:
 
```bash
firewall-cmd --permanent \
  --zone=internal \
  --add-source=192.168.20.0/24
 
firewall-cmd --reload
```
 
Verify:
 
```bash
firewall-cmd --zone=internal --list-all
```
 
Remove:
 
```bash
firewall-cmd --permanent \
  --zone=internal \
  --remove-source=192.168.20.0/24
 
firewall-cmd --reload
```
 
## 11. Firewall Logging and Monitoring
 
Check firewalld logs:
 
```bash
journalctl -u firewalld
```
 
Recent logs:
 
```bash
journalctl -u firewalld -n 50
```
 
Follow logs:
 
```bash
journalctl -u firewalld -f
```
 
Check firewall backend:
 
```bash
grep -E 'FirewallBackend' /etc/firewalld/firewalld.conf
```
 
Inspect nftables rules:
 
```bash
nft list ruleset
```
 
Inspect listening ports:
 
```bash
ss -tulnp
```
 
## 12. Network Security Verification
 
Check listening services:
 
```bash
ss -tulnp
```
 
Check network routes:
 
```bash
ip route
```
 
Check DNS:
 
```bash
cat /etc/resolv.conf
```
 
Test connectivity:
 
```bash
ping -c 4 8.8.8.8
```
 
Test a TCP port:
 
```bash
nc -vz SERVER_IP 22
```
 
Check firewall configuration:
 
```bash
firewall-cmd --list-all-zones
```
 
Check permanent configuration:
 
```bash
firewall-cmd --permanent --list-all-zones
```
 
## 13. Practical Lab
 
### Lab 1: Firewall Service Verification
 
```bash
systemctl status firewalld
firewall-cmd --state
firewall-cmd --get-active-zones
```
 
Expected result:
 
- firewalld is active.
- Default and active zones are identified.
- Network interfaces are assigned correctly.
 
### Lab 2: HTTP Service Management
 
Add HTTP:
 
```bash
firewall-cmd --permanent --add-service=http
firewall-cmd --reload
```
 
Verify:
 
```bash
firewall-cmd --query-service=http
firewall-cmd --permanent --query-service=http
```
 
Remove HTTP after testing:
 
```bash
firewall-cmd --permanent --remove-service=http
firewall-cmd --reload
```
 
### Lab 3: Custom Port Management
 
Add TCP 8080:
 
```bash
firewall-cmd --permanent --add-port=8080/tcp
firewall-cmd --reload
```
 
Verify:
 
```bash
firewall-cmd --query-port=8080/tcp
```
 
Remove:
 
```bash
firewall-cmd --permanent --remove-port=8080/tcp
firewall-cmd --reload
```
 
### Lab 4: Rich Rule Configuration
 
Create a source-specific SSH rule using the example in Section 9.
 
Verify:
 
```bash
firewall-cmd --list-rich-rules
```
 
Remove the test rule after verification.
 
### Lab 5: Firewall Configuration Audit
 
```bash
echo "===== FIREWALL STATUS ====="
firewall-cmd --state
 
echo "===== ACTIVE ZONES ====="
firewall-cmd --get-active-zones
 
echo "===== SERVICES ====="
firewall-cmd --list-services
 
echo "===== PORTS ====="
firewall-cmd --list-ports
 
echo "===== RICH RULES ====="
firewall-cmd --list-rich-rules
 
echo "===== LISTENING PORTS ====="
ss -tulnp
 
echo "===== FIREWALL LOGS ====="
journalctl -u firewalld -n 20 --no-pager
```
 
## 14. Troubleshooting
 
| Problem | Possible cause | Troubleshooting |
|---|---|---|
| Firewall inactive | Service stopped | Check systemctl status |
| Service inaccessible | Port blocked | Check firewall rules |
| SSH connection lost | SSH not allowed | Check SSH service rule |
| Configuration disappears | Runtime-only change | Use permanent configuration |
| Wrong zone assigned | Interface configuration | Check active zones |
| Application not reachable | Application not listening | Check ss -tulnp |
| Firewall command fails | Invalid service/rule | Review command and logs |
 
### Important troubleshooting commands
 
```bash
systemctl status firewalld
journalctl -xeu firewalld
firewall-cmd --list-all-zones
ss -tulnp
ip route
```
 
## 15. Enterprise Firewall Security Best Practices
 
1. Follow the principle of least privilege.
2. Allow only required services and ports.
3. Restrict administrative access to trusted networks.
4. Keep SSH access available during firewall changes.
5. Use permanent configurations for approved changes.
6. Verify rules after every configuration change.
7. Monitor firewall logs.
8. Document firewall changes.
9. Review firewall rules periodically.
10. Avoid exposing unnecessary services to public networks.
 
Never change production firewall rules without an approved change plan and an alternative management path.
 
## 16. Interview Questions and Answers
 
**Q1. What is firewalld?**
 
A: firewalld is a dynamic firewall management service for Linux systems.
 
**Q2. What is the difference between runtime and permanent configuration?**
 
A: Runtime changes apply immediately but do not survive reload. Permanent changes are saved and survive reloads.
 
**Q3. What is a firewall zone?**
 
A: A zone defines a trust level and associated firewall policy for network traffic.
 
**Q4. How do you allow HTTP traffic?**
 
A:
```bash
firewall-cmd --permanent --add-service=http
firewall-cmd --reload
```
 
**Q5. How do you allow a custom TCP port?**
 
A:
```bash
firewall-cmd --permanent --add-port=8080/tcp
firewall-cmd --reload
```
 
**Q6. How do you check active zones?**
 
A:
```bash
firewall-cmd --get-active-zones
```
 
**Q7. What is a rich rule?**
 
A: A rich rule provides advanced firewall filtering using conditions such as source IP, destination, service and port.
 
**Q8. How do you check firewall logs?**
 
A:
```bash
journalctl -u firewalld
```
 
**Q9. What is nftables?**
 
A: nftables is the modern Linux packet filtering framework used to implement firewall rules.
 
**Q10. How do you troubleshoot an inaccessible application port?**
 
A: Check application listening status, firewall rules, zone assignment, network routing and connectivity.
 
## 17. Practical Completion Checklist
 
- [ ] Verify firewalld status.
- [ ] Inspect firewall zones.
- [ ] Verify runtime and permanent configurations.
- [ ] Add and remove HTTP service.
- [ ] Add and remove custom TCP ports.
- [ ] Inspect interface assignments.
- [ ] Create and remove rich rules.
- [ ] Review firewall logs.
- [ ] Inspect listening ports.
- [ ] Complete firewall audit.
- [ ] Complete troubleshooting exercises.
- [ ] Review interview questions.
 
## 18. Day 10 Summary
 
Today we studied Linux firewall administration and network security.
 
Key skills:
 
- firewalld service management.
- Zone administration.
- Service and port configuration.
- Rich rules.
- Network interface security.
- Firewall logging.
- Configuration auditing.
- Troubleshooting.
