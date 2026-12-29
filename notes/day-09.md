 
# Day 09 — Linux Networking Administration & Troubleshooting
 
## 1. Learning Objectives
- Inspect Linux network interfaces.
- Understand IPv4 addressing and subnetting.
- Administer NetworkManager using nmcli.
- Understand DHCP and static IP configuration.
- Inspect routing and gateways.
- Troubleshoot DNS.
- Inspect network ports and sockets.
- Understand firewalld.
- Investigate enterprise connectivity incidents.
 
## 2. Interface Administration
 
```bash
ip link show
ip addr show
ip -br addr
ip -br link
ip -4 addr show
nmcli device status
```
 
## 3. NetworkManager
 
```bash
systemctl status NetworkManager
nmcli connection show
nmcli connection show --active
nmcli device status
```
 
## 4. IP Addressing and Subnetting
 
Example: 192.168.10.0/24
 
- Network: 192.168.10.0
- Netmask: 255.255.255.0
- Broadcast: 192.168.10.255
- Usable range: 192.168.10.1–192.168.10.254
 
Common prefixes:
- /24: 256 total addresses
- /25: 128 total addresses
- /26: 64 total addresses
- /27: 32 total addresses
- /28: 16 total addresses
- /30: 4 total addresses
 
## 5. Routing
 
```bash
ip route
ip route show default
ip route get 8.8.8.8
```
 
## 6. DNS Troubleshooting
 
```bash
cat /etc/resolv.conf
getent hosts google.com
nmcli device show
dig google.com
nslookup google.com
```
 
## 7. Network Connectivity
 
```bash
ping -c 4 127.0.0.1
ping -c 4 8.8.8.8
ping -c 4 google.com
```
 
## 8. Ports and Sockets
 
```bash
ss -tulnp
ss -tlnp
ss -ulnp
ss -tan
ss -s
```
 
## 9. Firewall Administration
 
```bash
systemctl status firewalld
firewall-cmd --state
firewall-cmd --get-active-zones
firewall-cmd --list-all
firewall-cmd --list-services
firewall-cmd --list-ports
```
 
## 10. Enterprise Troubleshooting Workflow
 
1. Inspect interface state.
2. Verify IP and subnet.
3. Check gateway and routing.
4. Test IP connectivity.
5. Test DNS resolution.
6. Inspect ports and sockets.
7. Review firewall configuration.
8. Check service logs.
9. Apply approved corrective action.
10. Verify and document recovery.
 
## 11. Interview Questions
 
**Q1. What is NetworkManager?**  
A: A Linux service that manages network devices and connection profiles.
 
**Q2. What is nmcli?**  
A: A command-line utility for managing NetworkManager.
 
**Q3. What is a default gateway?**  
A: The next-hop router used when no more specific route matches.
 
**Q4. What is DNS?**  
A: A naming system that resolves hostnames to IP addresses and other records.
 
**Q5. How do you inspect routing?**  
A: Use ip route.
 
**Q6. How do you inspect listening ports?**  
A: Use ss -tulnp.
 
**Q7. How do you check interface IP configuration?**  
A: Use ip addr or ip -br addr.
 
**Q8. How do you investigate DNS problems?**  
A: Check resolver configuration, use getent hosts and test DNS servers.
 
**Q9. What is DHCP?**  
A: A protocol that automatically provides network configuration to clients.
 
**Q10. What is the difference between TCP and UDP?**  
A: TCP provides connection-oriented reliable delivery; UDP provides connectionless datagrams without built-in delivery guarantees.
 
**Q11. How do you check firewalld?**  
A: Use firewall-cmd --state and firewall-cmd --list-all.
 
**Q12. What is CIDR?**  
A: Classless Inter-Domain Routing, a notation representing an IP network prefix.
 
## 12. Security and Operational Precautions
 
- Do not change active production IP configuration without recovery access.
- Do not disable firewalld as a troubleshooting shortcut.
- Protect SSH access when changing network settings.
- Use approved IP allocation and DNS information.
- Document network changes.
- Never publish real internal network details in public repositories.
 
